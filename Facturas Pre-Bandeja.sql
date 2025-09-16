-- Facturas Pre-Bandeja
SELECT
    fact.IDProveedor,
    det.FechaEmision,
    prov.razon_social,
    prov.fantasia,
    prov.IdCategoria,
    det.IDPreFactura,
 --   comp.Importe_Gravado,
    fact.Estado_PreFactura,
    prov.IdCentroCostos,
    det.Detalle,
--    fact.CentroCosto,
    COUNT(DISTINCT det.IDPreFactura) as unique_test
FROM sappPre_Facturas_Detalle AS det
LEFT JOIN sappCREDISHOPP_STRESS..sappPre_Facturas AS fact
ON det.IDPreFactura = fact.IDPreFactura
LEFT JOIN sappCREDISHOPP_STRESS..sappproveedores prov
ON fact.IDPreFactura = prov.idProveedor
LEFT JOIN sappCREDISHOPP_STRESS..sappCOMPROBANTES_COMPRA AS comp
ON prov.idProveedor = comp.IdProveedor
WHERE prov.IdCentroCostos = 6
--AND comp.solicitud = 'APB';
GROUP BY
    fact.IDProveedor,
    det.FechaEmision,
    prov.razon_social,
    prov.fantasia,
    prov.IdCategoria,
    det.IDPreFactura,
 --   comp.Importe_Gravado,
    fact.Estado_PreFactura,
    prov.IdCentroCostos,
    det.Detalle;
