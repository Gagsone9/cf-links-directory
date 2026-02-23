-- Import all categories and tools from the provided list

-- Categories
INSERT INTO categories (id, name, description, icon, display_order) VALUES
('cat-general', 'Links & Tools', 'General troubleshooting links and tools', '🔗', 0),
('cat-ddos', 'DDoS', 'DDoS attack analysis and mitigation tools', '🛡️', 1),
('cat-spectrum', 'Spectrum', 'Spectrum configuration and monitoring', '📡', 2),
('cat-bot', 'Bot Management', 'Bot detection and management tools', '🤖', 3),
('cat-waf', 'WAF', 'Web Application Firewall tools and configuration', '🔥', 4),
('cat-magic', 'Magic Transit', 'Magic Transit configuration and monitoring', '✨', 5),
('cat-network', 'Network', 'Network monitoring and troubleshooting', '🌐', 6),
('cat-performance', 'Performance', 'Performance monitoring and analysis', '⚡', 7),
('cat-argo', 'Argo', 'Argo Tunnel and Smart Routing', '🚀', 8),
('cat-reports', 'CSUP Reports', 'Team reports and dashboards', '📊', 9),
('cat-dns', 'DNS', 'DNS configuration and monitoring', '🌍', 10),
('cat-lb', 'Load Balancer', 'Load balancing configuration and health checks', '⚖️', 11),
('cat-api', 'API', 'API monitoring and troubleshooting', '🔌', 12),
('cat-ssl', 'SSL', 'SSL/TLS certificate management', '🔒', 13),
('cat-logs', 'Logs', 'Log streaming and analysis', '📝', 14),
('cat-errors', 'Errors', 'Error tracking and debugging', '❌', 15),
('cat-websockets', 'Websockets', 'WebSocket monitoring', '🔌', 16);

-- General Links & Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-001', 'cat-general', 'Release Manager', 'Software release tracking', 'https://release-manager.cfdata.org/#/releases', 0),
('tool-002', 'cat-general', 'Useful Kibana Links', 'Collection of useful Kibana queries', 'https://wiki.cfdata.org/display/CSUP/Useful+Kibana+links', 1),
('tool-003', 'cat-general', 'Useful Grafana Links', 'Collection of useful Grafana dashboards', 'https://wiki.cfdata.org/display/CSUP/Useful+Grafana+Links', 2),
('tool-004', 'cat-general', 'Premium Support Guide', 'Premium Support customer pages', 'https://wiki.cfdata.org/display/CSUP/Premium+Support+Customer+Pages', 3),
('tool-005', 'cat-general', 'Useful Clickhouse Queries', 'ClickHouse query examples', 'https://wiki.cfdata.org/display/CSUP/Solution+Useful+ClickHouse+%28Tabix%29+Queries', 4),
('tool-006', 'cat-general', 'Commands used by Support', 'Common support commands', 'https://wiki.cfdata.org/display/CSUP/Commands+used+by+Support', 5),
('tool-007', 'cat-general', 'Zone Metrics', 'Zone-level metrics dashboard', 'https://grafana.cfdata.org/goto/0o6FuRIIR?orgId=1', 6),
('tool-008', 'cat-general', 'Tracegen', 'Trace generation tool', 'https://tracegen.cfperf.net/', 7),
('tool-009', 'cat-general', 'Provision API', 'Provisioning API documentation', 'https://provision-access.cfdata.org/docs', 8),
('tool-010', 'cat-general', 'CSUP Tool Link', 'CSUP tools portal', 'https://tools.cfsup.com/', 9),
('tool-011', 'cat-general', 'Ninja Panel Tool', 'Ninja Panel projects', 'https://ninjapanel.cfdata.org/pages/projects/', 10),
('tool-012', 'cat-general', 'Ninja Panel Audit Logs', 'Audit log viewer', 'https://ninjapanel.cfdata.org/auditlogs', 11),
('tool-013', 'cat-general', 'Chat Departments', 'Chat department assignments', 'https://chat-dept-v2.cloudflaresupport.workers.dev/?code=yEhoSOdxqeG8O1ed1k6aH4sLO4Uhu8', 12),
('tool-014', 'cat-general', 'Ninja Panel Feature Flipper', 'Feature flag management', 'https://ninjapanel.cfdata.org/product-features', 13),
('tool-015', 'cat-general', 'Software Version', 'Software version tracking', 'https://grafana.cfdata.org/goto/XPhF7Z5Sg?orgId=1', 14),
('tool-016', 'cat-general', 'HTML Validator', 'W3C HTML validator', 'https://validator.w3.org/nu/', 15),
('tool-017', 'cat-general', 'Flute', 'Internal tool', 'https://flute.cfdata.org/', 16),
('tool-018', 'cat-general', 'CF Incident Wizard', 'Incident creation wizard', 'https://incident.cfsup.com/', 17),
('tool-019', 'cat-general', 'PagerDuty', 'Incident management', 'https://cloudflare.pagerduty.com/incidents', 18),
('tool-020', 'cat-general', 'Jaeger UI', 'Distributed tracing', 'https://tracing.cfdata.org/search', 19),
('tool-021', 'cat-general', 'Geo IP', 'GeoIP comparison tool', 'https://geoip-compare-staging.fl.cfdata.org/', 20);

-- DDoS Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-101', 'cat-ddos', 'L7 Attack Analysis', 'Layer 7 attack analysis dashboard', 'https://grafana.cfdata.org/goto/EttsIzcIg?orgId=1', 0),
('tool-102', 'cat-ddos', 'DoSD Grafana', 'DoS detection dashboard', 'https://grafana.cfdata.org/goto/LgM8IzcIg?orgId=1', 1),
('tool-103', 'cat-ddos', 'DDoS Training Recordings', 'Training session recordings', 'https://wiki.cfdata.org/display/CSUP/Training+Session+Recordings', 2),
('tool-104', 'cat-ddos', 'DoS Source', 'DoSD source code', 'https://bitbucket.cfdata.org/projects/DOS/repos/dosd/browse/deploy/k8s/dosd/filters.toml', 3),
('tool-105', 'cat-ddos', 'DDoS Rulesets', 'DDoS ruleset viewer', 'https://rulesets-dev.pages.dev/ruleset-l7', 4),
('tool-106', 'cat-ddos', 'CSUP Attack Analysis', 'Attack analysis dashboard', 'https://grafana.cfdata.org/goto/dqMgugISg?orgId=1', 5),
('tool-107', 'cat-ddos', 'Top IPs', 'Top IP addresses dashboard', 'https://grafana.cfdata.org/goto/tXBSgksSg?orgId=3', 6),
('tool-108', 'cat-ddos', 'HTTP Attacks', 'HTTP attack monitoring', 'https://grafana.cfdata.org/goto/he-NuRIIR?orgId=1', 7),
('tool-109', 'cat-ddos', 'Rate Limiting Suggestion', 'Rate limiting recommendations', 'https://grafana.cfdata.org/goto/dKODXgSIR?orgId=1', 8),
('tool-110', 'cat-ddos', 'ABR Kitchen Sink', 'Advanced Bot Rules dashboard', 'https://grafana.cfdata.org/goto/Fha7HW5Ig?orgId=1', 9),
('tool-111', 'cat-ddos', 'Flowtrackd Global', 'Global flow tracking', 'https://grafana.cfdata.org/goto/3LlbIZ5Ig?orgId=1', 10),
('tool-112', 'cat-ddos', 'Flowtrackd Colo', 'Colo flow tracking', 'https://grafana.cfdata.org/goto/8S-bOZcIR?orgId=1', 11),
('tool-113', 'cat-ddos', 'Thanos Query', 'Metrics query interface', 'https://metrics.cfdata.org/graph', 12),
('tool-114', 'cat-ddos', 'Samplerd Explorer', 'Sample data explorer', 'https://grafana.cfdata.org/goto/aCH9OW5Ig?orgId=1', 13);

-- Spectrum Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-201', 'cat-spectrum', 'Spectrum Admin API', 'Internal API for Spectrum config', 'https://spectrum-admin-ro.cfdata.org/admin/ro/', 0),
('tool-202', 'cat-spectrum', 'Edens Proxyanything', 'Proxy monitoring', 'https://grafana.cfdata.org/goto/pJx6Gz5Ig?orgId=1', 1),
('tool-203', 'cat-spectrum', 'Spectrum by Zone', 'Zone-level Spectrum stats', 'https://grafana.cfdata.org/goto/prHR7kcSg?orgId=1', 2),
('tool-204', 'cat-spectrum', 'Spectrum Events', 'Event monitoring', 'https://grafana.cfdata.org/goto/47Oknz5Ig?orgId=1', 3),
('tool-205', 'cat-spectrum', 'Spectrum Stats by Zone', 'Detailed zone statistics', 'https://grafana.cfdata.org/goto/GuXznz5SR?orgId=1', 4),
('tool-206', 'cat-spectrum', 'Status Codes by Zone', 'Status code tracking', 'https://grafana.cfdata.org/goto/ODzZnzcIR?orgId=1', 5);

-- Bot Management Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-301', 'cat-bot', 'Bots Directory', 'Bot signature directory', 'https://bots-directory.cfdata.org/search', 0),
('tool-302', 'cat-bot', 'Bots Admin', 'Bot management admin panel', 'https://ninjapanel.cfdata.org/bots-admin', 1),
('tool-303', 'cat-bot', 'Bots Troubleshooting', 'Bot troubleshooting tools', 'https://ninjapanel.cfdata.org/bots/troubleshooting', 2),
('tool-304', 'cat-bot', 'UserAgent Parser', 'Parse and analyze user agents', 'https://explore.whatismybrowser.com/useragents/parse/', 3),
('tool-305', 'cat-bot', 'Attack Database', 'Attack pattern database', 'https://attackdb-access.cfdata.org/', 4),
('tool-306', 'cat-bot', 'Bot Management Dashboard', 'Main BM dashboard', 'https://grafana.cfdata.org/goto/DVgL7kcIR?orgId=3', 5),
('tool-307', 'cat-bot', 'Bot Hunters', 'Bot detection dashboard', 'https://grafana.cfdata.org/goto/V8A_7k5IR?orgId=3', 6),
('tool-308', 'cat-bot', 'Signature Specific', 'Signature-specific metrics', 'https://grafana.cfdata.org/goto/WZyunz5Ig?orgId=3', 7),
('tool-309', 'cat-bot', 'BM Heuristics', 'Heuristic analysis', 'https://grafana.cfdata.org/goto/09BrnkcIR?orgId=3', 8),
('tool-310', 'cat-bot', 'ML Shadow Mode', 'ML model comparison', 'https://grafana.cfdata.org/goto/kXt5yXBSg?orgId=3', 9);

-- WAF Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-401', 'cat-waf', 'WAF Rules Source', 'WAF rules source code', 'https://bitbucket.cfdata.org/projects/NGINX/repos/waf-rules/browse/', 0),
('tool-402', 'cat-waf', 'Firewall Rules API', 'Internal firewall rules API', 'https://firewallrules-admin.svc.cfdata.org/config/', 1),
('tool-403', 'cat-waf', 'IP Access Rules API', 'IP access rules management', 'https://firewallaccessrules-admin.svc.cfdata.org/config', 2),
('tool-404', 'cat-waf', 'Rulesets API', 'Rulesets management API', 'https://rulesets-admin.svc.cfdata.org/', 3),
('tool-405', 'cat-waf', 'WAF URI Config', 'WAF URI configuration', 'https://wafuriconfig-admin.svc.cfdata.org/config', 4),
('tool-406', 'cat-waf', 'Rulesets Admin UI', 'Rulesets admin interface', 'https://rulesets-admin-ui.firewall.team/', 5),
('tool-407', 'cat-waf', 'Challenge Platform', 'Challenge platform toolbox', 'https://challenge-platform-toolbox.cfdata.org/', 6),
('tool-408', 'cat-waf', 'IPInfo API', 'IP information lookup', 'https://ipinfo-wiki.cfdata.org/', 7),
('tool-409', 'cat-waf', 'MaxMind Database', 'GeoIP database lookup', 'https://www.maxmind.com/en/geoip-demo', 8),
('tool-410', 'cat-waf', 'Vulnerability CVE', 'CVE vulnerability feed', 'https://vulnerability-feed.managed-rules.cfdata.org/', 9),
('tool-411', 'cat-waf', 'WAF Migration Status', 'WAF migration tracking', 'https://waf-migration-status-admin.managed-rules.cfdata.org/', 10),
('tool-412', 'cat-waf', 'IP Lists Admin', 'IP list management', 'https://segments-admin.svc.cfdata.org/', 11);

-- Magic Transit Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-501', 'cat-magic', 'Magic Firewall Rules API', 'Magic Firewall rules management', 'https://rulesets-admin.svc.cfdata.org/', 0),
('tool-502', 'cat-magic', 'IPSec Tunnel Kibana', 'IPSec tunnel logs', 'https://kibana.cfdata.org/goto/86f62c152c0c385dd12f3e2783a2c3a5', 1),
('tool-503', 'cat-magic', 'Conduit API', 'Conduit configuration API', 'https://conduit-api.cfdata.org/', 2),
('tool-504', 'cat-magic', 'Addressing UI', 'IP addressing management', 'https://ninjapanel.cfdata.org/addresses/', 3),
('tool-505', 'cat-magic', 'Drop Explorer', 'Packet drop analysis', 'https://grafana.cfdata.org/goto/APiQPOJIR?orgId=1', 4),
('tool-506', 'cat-magic', 'Flow Based Monitoring', 'FBM dashboard', 'https://grafana.cfdata.org/goto/DexiOWcIg?orgId=1', 5),
('tool-507', 'cat-magic', 'Tunnel Flow', 'Tunnel traffic flow', 'https://grafana.cfdata.org/goto/wrNYOZcSR?orgId=1', 6),
('tool-508', 'cat-magic', 'Netvisior', 'Network visibility tool', 'https://grafana.cfdata.org/goto/FlOUdZcSR?orgId=1', 7),
('tool-509', 'cat-magic', 'Tunnel Health Check', 'Tunnel health monitoring', 'https://grafana.cfdata.org/goto/syH8PdJIR?orgId=1', 8);

-- Network Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-601', 'cat-network', 'Webhook Kibana', 'Webhook logs', 'https://kibana.cfdata.org/goto/475cd38329d3e7a16ca6e39aae728195', 0),
('tool-602', 'cat-network', 'Where Is It Up', 'Global uptime checker', 'https://wheresitup.com/', 1),
('tool-603', 'cat-network', 'PCAP Collector', 'Packet capture tool', 'https://pcap-collector.cfdata.org/', 2),
('tool-604', 'cat-network', 'Colostat', 'Colo status checker', 'https://colostat.cfdata.org/', 3),
('tool-605', 'cat-network', 'Prefix Advertisement', 'BGP prefix monitoring', 'https://grafana.cfdata.org/goto/FjVkSW5IR?orgId=1', 4),
('tool-606', 'cat-network', 'Colo Network Interface', 'Network interface stats', 'https://grafana.cfdata.org/goto/H8viIW5IR?orgId=1', 5),
('tool-607', 'cat-network', 'Colo Metrics', 'Colo-level metrics', 'https://grafana.cfdata.org/goto/xMPgHWcIR?orgId=1', 6),
('tool-608', 'cat-network', 'CF IP Details', 'IP information lookup', 'https://provision-access.cfdata.org/v3/cidrs/', 7),
('tool-609', 'cat-network', 'Looking Glass', 'BGP looking glass', 'https://lg.ring.nlnog.net/', 8),
('tool-610', 'cat-network', 'Ping Test', 'Global ping test', 'https://ping.pe/', 9),
('tool-611', 'cat-network', 'Netvisior Traceroute', 'Traceroute tool', 'https://netvisor.cfdata.org/', 10),
('tool-612', 'cat-network', 'PeeringDB', 'Peering database', 'https://www.peeringdb.com/', 11),
('tool-613', 'cat-network', 'Peering Portal', 'CF peering portal', 'https://peering.cloudflare.com/', 12),
('tool-614', 'cat-network', 'Netbox', 'Network inventory', 'https://netbox-access.cfdata.org/', 13),
('tool-615', 'cat-network', 'Traffic Manager', 'Traffic management', 'https://trafficmgr.as13335.net/', 14),
('tool-616', 'cat-network', 'Nettools', 'Network tools collection', 'https://nettools.as13335.net/', 15),
('tool-617', 'cat-network', 'RIPE Atlas', 'Network measurement platform', 'https://atlas.ripe.net/', 16);

-- Performance Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-701', 'cat-performance', 'Customer Performance', 'Customer performance dashboard', 'https://grafana.cfdata.org/goto/4p9baz5Ig?orgId=1', 0),
('tool-702', 'cat-performance', 'Zone Overview', 'Zone performance overview', 'https://grafana.cfdata.org/goto/K_Zfak5IR?orgId=1', 1),
('tool-703', 'cat-performance', 'Zone Traffic per Colo', 'Traffic by colo', 'https://grafana.cfdata.org/goto/GUgE-k5IR?orgId=1', 2),
('tool-704', 'cat-performance', 'NEL Dashboard', 'Network Error Logging', 'https://grafana.cfdata.org/goto/PmS8-z5Sg?orgId=1', 3),
('tool-705', 'cat-performance', 'Colo Traffic', 'Colo traffic analysis', 'https://grafana.cfdata.org/goto/HZp0_kcIg?orgId=1', 4),
('tool-706', 'cat-performance', 'HTTP Performance Tool', 'HTTP performance testing', 'https://tools.cfsup.com/perf', 5),
('tool-707', 'cat-performance', 'Impact Dashboard', 'Colo impact analysis', 'https://grafana.cfdata.org/goto/HnSJqy6Sg?orgId=1', 6);

-- Argo Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-801', 'cat-argo', 'Tunnel Admin API', 'Tunnel configuration API', 'https://tunnelstore-admin.tun.cfdata.org/admin/tunnels', 0),
('tool-802', 'cat-argo', 'Tunnel Kibana', 'Tunnel logs', 'https://kibana.cfdata.org/goto/c42ee6412fcd25be0561f73d978293ca', 1);

-- CSUP Reports
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-901', 'cat-reports', 'WiW Report', 'Week in Week report', 'https://lookerstudio.google.com/u/0/reporting/1-Cf03MvWxiTrxofCUsSKynaUnc9TC3Ga/', 0),
('tool-902', 'cat-reports', 'Roster', 'Team roster', 'https://my.tanda.co/locations', 1);

-- DNS Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-1001', 'cat-dns', 'rrDNS Kibana', 'DNS logs', 'https://kibana.cfdata.org/goto/999c567ec1361f162ea7e1f1235c7f26', 0),
('tool-1002', 'cat-dns', 'DNS Error Kibana', 'DNS error logs', 'https://kibana.cfdata.org/goto/cf63f399e1abd4de011df67289095888', 1),
('tool-1003', 'cat-dns', 'DNS Journal Errors', 'DNS journal error logs', 'https://kibana.cfdata.org/goto/0d0244d12e788c02f209889d5d3e5dc7', 2),
('tool-1004', 'cat-dns', 'DNS Playground', 'DNS testing environment', 'https://grafana.cfdata.org/goto/ao8HnWcSR?orgId=1', 3);

-- Load Balancer Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-1101', 'cat-lb', 'G6 Routing', 'Load balancer routing', 'https://grafana.cfdata.org/goto/lOxOMk5SR?orgId=1', 0),
('tool-1102', 'cat-lb', 'Eden LB Zone Stats', 'Zone-level LB stats', 'https://grafana.cfdata.org/goto/876Ink5Sg?orgId=1', 1),
('tool-1103', 'cat-lb', 'Eden LB Health Check', 'Health check monitoring', 'https://grafana.cfdata.org/goto/bRdI7k5IR?orgId=1', 2),
('tool-1104', 'cat-lb', 'Health Check Probe', 'Health check probe logs', 'https://kibana.cfdata.org/goto/ad41fbeb4ac1ebe9ed5c3704faa36601', 3),
('tool-1105', 'cat-lb', 'Health Check Emails', 'Health check email logs', 'https://kibana.cfdata.org/goto/3bd93c462be8823570e0ca30919830cb', 4),
('tool-1106', 'cat-lb', 'LB Flight Deck', 'Load balancer admin UI', 'https://g6-topologymgr-internal.svc.cfdata.org/admin/ui/', 5);

-- API Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-1201', 'cat-api', 'API Kibana', 'API logs', 'https://kibana.cfdata.org/goto/49e1b6b397040eb209342a78133d93ef', 0),
('tool-1202', 'cat-api', 'API Grafana', 'API metrics', 'https://grafana.cfdata.org/goto/RjpJWZcSg?orgId=1', 1),
('tool-1203', 'cat-api', 'API Gateway', 'API gateway logs', 'https://kibana.cfdata.org/goto/5875ccf2f2fb5258adfee1932cb07a13', 2),
('tool-1204', 'cat-api', 'API 429 Errors', 'Rate limit errors', 'https://kibana.cfdata.org/goto/734f6e3f72e275981807c5f6581c10a7', 3);

-- SSL Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-1301', 'cat-ssl', '403 Error Kibana', 'SSL 403 error logs', 'https://kibana.cfdata.org/goto/cb036df5ecdaf5bd61e1c140a2daf523', 0),
('tool-1302', 'cat-ssl', 'COMS UI', 'Certificate management UI', 'https://bushbaby.cfdata.org/ui/', 1),
('tool-1303', 'cat-ssl', 'COMS Grafana', 'Certificate metrics', 'https://grafana.cfdata.org/goto/PMu3GZcSg?orgId=1', 2),
('tool-1304', 'cat-ssl', 'SSL Validation Kibana', 'SSL validation logs', 'https://kibana.cfdata.org/goto/cdab283dec93243a7cdcbb9d9e7f90ff', 3),
('tool-1305', 'cat-ssl', 'Ninja Panel SSL', 'SSL management panel', 'https://ninjapanel.cfdata.org/ssls', 4);

-- Logs Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-1401', 'cat-logs', 'Logstream Kibana', 'Log streaming', 'https://kibana.cfdata.org/goto/8d15f2a703a606fe9ec3d622b3616cee', 0),
('tool-1402', 'cat-logs', 'Log Jobs Grafana', 'Log job monitoring', 'https://grafana.cfdata.org/goto/23qMVz5IR?orgId=1', 1),
('tool-1403', 'cat-logs', 'Logpush Kibana', 'Logpush monitoring', 'https://kibana.cfdata.org/goto/81a636c9a940ba91a6ef1714e19781c1', 2),
('tool-1404', 'cat-logs', 'Zone Versioning', 'Zone version tracking', 'https://kibana.cfdata.org/goto/73e413ae97e61305d203bf316d5a7177', 3);

-- Error Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-1501', 'cat-errors', 'Nginx Errors', 'Nginx error logs', 'https://kibana.cfdata.org/goto/8d2a5d174f708b34767a116c4d6ab5ff', 0),
('tool-1502', 'cat-errors', 'Nginx Logs', 'General Nginx logs', 'https://kibana.cfdata.org/goto/1fd8866a133844db2f97c614d878b24d', 1),
('tool-1503', 'cat-errors', 'Zone Keeper', 'Zone keeper logs', 'https://kibana.cfdata.org/goto/d2f7bc7ff053a9052e38365a0582b32a', 2);

-- WebSocket Tools
INSERT INTO tools (id, category_id, name, description, url, display_order) VALUES
('tool-1601', 'cat-websockets', 'WebSocket Grafana', 'WebSocket monitoring', 'https://grafana.cfdata.org/goto/ger45R1SR?orgId=1', 0);
