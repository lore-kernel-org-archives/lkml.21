Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.165.57.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908250;
	b=oMNxVy5sRxO9Wus95QUs9A24l5/UCjg1120f90briI8W+kCbKn3jiKg2PNtzgnqLiPpd
	 tRUUOpp1d6JB3o7wPhRBjOuPIRAt1YQYPlwId2zKUAVS57hruLO9Gye28xawDB6+HOdh/
	 eyyWoq4ZCWuPnreOJXxki29vfo8JFCtjDXy6f4UMo+6wrrrPqSCQwWeOo6IVJwiaRrdYF
	 udwVwVqsqxU82P0omO+jtwUekH+ecBYvwvJjxbRnQSRYBjwoTCqHaNbYPegwCTAHT5+Ne
	 xPFMyXwIbe5Umx7EOMZ8xeA0m66C9WBEImE/aZ8HyJAUnLJh7a+b9y/GEz5bFZX84cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908250;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=no0njn+cL+f7vXCrGqvRprQiQRabVM+EkjDuKbByygQ=;
	b=ZPj2zuDcwrR0X40PKvcNfJVg4qGI9k8kNTDbtz21i3pblCmZm1Png2fgTOCWKu7CqX1t
	 JJ8Y5vcfmaFFnXSUzw7OMdwPbcHAw11fyhzTMdnAxIx8aK9iK8CnE/N6rgc72I88R6Wuz
	 x9iALPzGez2FgLZeCd0Fs+3RGdCexjI4hGnGTYz0bJvy2Wo/U7zdh5VEoilFc+pbmZfcT
	 3sv7sh5zRq9KrpG7Jc8k4Xdr2iLl1uPJSbX2Pib2RI1hdjpZ595MjsvkdMP3PzYT+4cSX
	 sUc6Vm8CpGNwPLym//iTS3YWjvNPznhY3ayNSF8OVbkJs2ZHoxy0qq8ufCqXzI1k4ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=XC6BPuwN;
	arc=none smtp.remote-ip=188.165.57.91
Received: from 1.mo583.mail-out.ovh.net (1.mo583.mail-out.ovh.net [188.165.57.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8D1606A685
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB8D1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=XC6BPuwN
Received: from director8.ghost.mail-out.ovh.net (unknown [10.109.231.250])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4jlY3h6XHDz5wl8
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:10:40 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-tf6cn (unknown [10.110.164.244])
	by director8.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 33C6BC017D;
	Thu, 10 Dec 2026 13:10:40 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.105])
	by ghost-submission-7ccd8bbbb6-tf6cn with ESMTPSA
	id VB+ANM6kGmuxlS4A4PxpTw:T2
	(envelope-from <filip.golas@3mdeb.com>); Thu, 10 Dec 2026 13:10:40 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-105G006643b47cb-c51a-497f-927a-0cde1053a734,
                    AD663B9FAB5E71DF863D96EEC03FBF91451632FD) smtp.auth=filip.golas@3mdeb.com
X-OVh-ClientIp:213.192.77.249
From: =?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
To: =?UTF-8?q?Micha=C5=82=20Kope=C4=87?= <michal.kopec@3mdeb.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
Subject: [PATCH v6 1/3] platform/x86: dasharo-acpi: Extract dasharo_call() from dasharo_read_channel()
Date: Thu, 10 Dec 2026 14:10:33 +0100
Message-ID: <20261210131035.1884261-2-filip.golas@3mdeb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210131035.1884261-1-filip.golas@3mdeb.com>
References: <20261210131035.1884261-1-filip.golas@3mdeb.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 11875992217983709167
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGpnO3+Lj4O7zZWoltPjTsg/2eAUlIHvXIHNtMV/nJVEZ3SEwmW+v6rLYVes+V7QvMdnoQr17DnR33+FCZvF+sEgLpgVFJ2F6zae3Pzm+aJT5P4JItN4Ht0Drf5zlKzOIW9XZNfTMiuHmoosriA0hhKbRSXJha+15ME5y3UoyWjMb6H4BdFavU88BTD2GK/72AAQ7VEMgUZXjUSGI6p6uY0Ji4dRaL2vFuO+Ny+YrvJ8uYgjshEWuO8lb4mJ/U6bBuipN986JkZAUsu9vy6aAK/72C5VXkmXlCpFD6Xj6d4y/LelWq4uhfXLR5c/N1Rdot3Icy/QaE3oVcnXSqHk7qsYTMHanKTgzp8mnGNl4YPt+lPndU6tZANSmJa+lOMvs8wWP/lxUp+t9geZgagPvIB5V/R4Hs+VABenygnRS2gfGzpXqN71G1mBFgLhC5y3GM8QyJYbFyjd5gEXl1KLXEKvfzTkBSsugkW39Hr/3EAOD0TRRLz26a0bPszR+0iNN0PS5SMh4v0vFYZkRgkrx9LtX8ouQMFncjzQmhHKn80GPoZyH+hYgTi1yx5m/0V9vkos4ZFvO48FL5Bh3t9kitDJL1G3pnbH3mgP1ByL8ZIEfAF054gAApnR4c41OVqHSKW94Du0WYG0iHTw9tQzNom0npMskqGGablglSxoJ8jsA
DKIM-Signature: a=rsa-sha256; bh=no0njn+cL+f7vXCrGqvRprQiQRabVM+EkjDuKbByygQ=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796908240; v=1;
 b=XC6BPuwNxPWdy70NlOUPQb7Q48c2J8zPcl62in6goN/2cfhUBZeQIQjtSFVg2Dw+vGe0/Hh4
 2pN7yFqk/vNbDdWwAlJIr5E9geFXPZyB2M0SXJ95mYI8c5mO2fkfryH25xE9osLkNX5AupaYPGC
 68DKtsWFJmLNDI+P4IpzoPxXdK5V0dsZMDIxzjj0RIRW60RJK5MTwgp2GcRsAfu1VFIb0EfzYNw
 30Rp4NFkPMBZT31sHCeHJdtB8rY23xMeBd2SfjBhof1prBIAconl+MezdfcFXHLaa7oOPk0zZwg
 IUmMiUhgc9QoYv5TNlnVfCNp+us09R2gxhp5zA0U6dFfg==

Move the ACPI method evaluation out of dasharo_read_channel() into a new
dasharo_call() helper, which additionally accepts up to two extra integer
arguments after the channel's group and index. This allows the upcoming
write and fan curve support to reuse the same code path.

No functional change intended.

Signed-off-by: Filip Gołaś <filip.golas@3mdeb.com>
---
 drivers/platform/x86/dasharo-acpi.c | 40 +++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/drivers/platform/x86/dasharo-acpi.c b/drivers/platform/x86/dasharo-acpi.c
index dfea00cdde18..13d97eb43511 100644
--- a/drivers/platform/x86/dasharo-acpi.c
+++ b/drivers/platform/x86/dasharo-acpi.c
@@ -93,13 +93,18 @@ static int dasharo_get_feature_cap_count(struct dasharo_data *data, enum dasharo
 	return count;
 }
 
-static int dasharo_read_channel(struct dasharo_data *data, char *method, enum dasharo_feature feat, int channel, long *value)
+/*
+ * Evaluate a DASH method taking the group and index of a channel, followed by
+ * up to two more integer arguments, and returning an integer.
+ */
+static int dasharo_call(struct dasharo_data *data, const char *method, enum dasharo_feature feat,
+			int channel, const u64 *args, unsigned int n_args, u64 *ret)
 {
 	struct acpi_object_list obj_list;
-	union acpi_object obj[2];
+	union acpi_object obj[4];
 	acpi_handle handle;
 	acpi_status status;
-	u64 val;
+	unsigned int i;
 
 	if (feat >= ARRAY_SIZE(data->capabilities))
 		return -EINVAL;
@@ -107,20 +112,35 @@ static int dasharo_read_channel(struct dasharo_data *data, char *method, enum da
 	if (channel >= data->caps_found[feat])
 		return -EINVAL;
 
+	if (n_args > ARRAY_SIZE(obj) - 2) // 2 fixed args always at obj[0] and obj[1]
+		return -EINVAL;
+
 	obj[0].type = ACPI_TYPE_INTEGER;
 	obj[0].integer.value = data->capabilities[feat][channel].group;
 	obj[1].type = ACPI_TYPE_INTEGER;
 	obj[1].integer.value = data->capabilities[feat][channel].index;
-	obj_list.count = 2;
-	obj_list.pointer = &obj[0];
+	for (i = 0; i < n_args; ++i) {
+		obj[2 + i].type = ACPI_TYPE_INTEGER;
+		obj[2 + i].integer.value = args[i];
+	}
+	obj_list.count = 2 + n_args;
+	obj_list.pointer = obj;
 
 	handle = ACPI_HANDLE(&data->pdev->dev);
-	status = acpi_evaluate_integer(handle, method, &obj_list, &val);
-	if (ACPI_FAILURE(status))
-		return -ENODEV;
+	status = acpi_evaluate_integer(handle, (acpi_string)method, &obj_list, ret);
+	return ACPI_FAILURE(status) ? -ENODEV : 0;
+}
 
-	*value = val;
-	return 0;
+static int dasharo_read_channel(struct dasharo_data *data, const char *method,
+				enum dasharo_feature feat, int channel, long *value)
+{
+	u64 val;
+	int ret;
+
+	ret = dasharo_call(data, method, feat, channel, NULL, 0, &val);
+	if (!ret)
+		*value = val;
+	return ret;
 }
 
 static int dasharo_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
-- 
2.56.1

