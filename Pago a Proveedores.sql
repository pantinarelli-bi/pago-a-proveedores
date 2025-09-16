--Query para facturas pendientes de pago--
SELECT
    comp.IdProveedor,
   CONVERT(VARCHAR, comp.FechaEmision, 23) AS Fecha,
    prov.razon_social,
    prov.fantasia,
    prov.IdCategoria,
    comp.Comprobante_Numero,
    comp.Importe_Gravado,
    comp.solicitud,
    comp.IdCentroCostos,
    comp.Detalle
FROM sappCREDISHOPP_STRESS..sappCOMPROBANTES_COMPRA AS comp
LEFT JOIN sappCREDISHOPP_STRESS..sappproveedores AS prov
    ON comp.IdProveedor = prov.idProveedor
WHERE comp.IdCentroCostos = 6
    AND comp.solicitud IN ('PEN', 'AUP', 'ACT', 'APB');