Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233268;
	b=kO3v/mOQ9c/2oxG5nv1S7leDPcttrCcwY8D1Em7qbOJvU2VXr28weQgE8MBtmJtIJlfX
	 2cLlQNNAwDIMoGGp4jksLgQNh95K0Tsoxo5ZgVnWjLVTkH/3bnc8vNPUTzONTHN+/Bk3x
	 ExgqZ8pR968K/s0Kar01PF/zkChI2w9yfFM81DVgKSx6jzVvjAZKI7nChOb4u5DsyZRlm
	 y2AffvzJJnN0r5fURzoHYPY0W3giGY68b743WBDl/X+TUkb97KsxlxmRJfNS/PUE2bu5x
	 YjThg7QgncOAhT59GmMZQC83f3NA0BFCS5Zb2kiA9wL7kaysy0umCEWCr6jZQukQJWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=07Q+y+Cy68s5KUr2gO/ZlOsbo2PFfXqL4qEPSYXAbbQ=;
	b=FUsjCBEUfE+ikYvvh2OgSsYuZ0FNIiOWh5iAdpKHJVWfluN/arMLUcpks2oOmQ+vFm9G
	 dJZH0O6FJdz4jKgkuvc9eVI2xLI/sAiIVFx7Ks2iLu3Wizl3GOcFmJJrOW9E/BbYOQrcg
	 DpA5OzNHiGH8IFYY0q/EYeXbES0BxK9xlN8WF12G5mGVl6Ty/CSqp1Xpuc7J3rM6s5gn6
	 SzWyupUwOhVYmAPESRvhQ9CAq6aQkaXKXXLl8Y3OZ8EXBE/Gc/1CkW3uRLWXKX2+pkGHj
	 ZGLlFuXdgSbFzkHM9yh5Wl7WX06YEaJVSyTyOeD9yeO+Jtr+2iiLrpw+AOxGQUipyLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U0N/7oAU";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D1F606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D1F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0N/7oAU
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b59dfe466bso6866506c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233267; x=1796838067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=07Q+y+Cy68s5KUr2gO/ZlOsbo2PFfXqL4qEPSYXAbbQ=;
        b=U0N/7oAUsWuoFMzNsVxtPqBzOZGmv26Yvi37d9hjsZE5PMFyYPVtKgJEUTUth8xZzP
         Rb+Pqgrq25QxCimn+s2KuhdLBkExo8JrGUiBYcWBsHG9JiVIY9ky7sLXIG+M3B4ERPn5
         +7sWvN1N+K4KJIcVg8rFUo7lsurL3leT7g1N32U3SVUyUMtr/uMlm02CHz5oCY9LIA2T
         VMhA9Zt0Y0+bk2NONq/r68BcDCr5xLHTknPske4H0jlytVKe4Jd6GKGp4RMKsWQ+LiS8
         SBqLD5EhWq4szJgrHsSBZWRQhzSpa0VvCJ/JvC7h797tALKl4PXj6DHasN1D80pvIoUi
         bv3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233267; x=1796838067;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07Q+y+Cy68s5KUr2gO/ZlOsbo2PFfXqL4qEPSYXAbbQ=;
        b=2N5Nu21QoqDQXOZDndhBuBs7NNKbe/yspHaJ4lOeQs34EESFbOtR3ZHQk3cEAkaQhJ
         azBJCmCkoNnFZWl0Bi6ryqGDjbTVnWMXKp19ZkOGk2Nj7dZmuC1+KO9PjMvKi0q999Kc
         rpcNSnOIq3twklwxG8kQY1B70WxJGhd1IgxYGzYIGZCJRFDdXOuOSUvPKD+IzqX/HZtg
         Q9wy1BxJBhNBQiQn/odp+0C6TzlV99uwRLRRR3REuzFOhxQu8m7DRQjtcwdZO5c6FLmS
         ENNTq3Xw37Ni1FWngZBKWYo0X5Oe/vgjpo2Qq470SFUJQ7kKlHfyPDIT4LjsAGjcjIxC
         owyg==
X-Forwarded-Encrypted: i=1; AL+hErE9Faj9Gvc0Jg3R3qrdiBKllXOMNPKId1cGwO1G/3E5VNUXMbHzo6WmrhrfYY9hpUNFJW2zugSp70IW57Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nPDAPqvw9TcChXLoqn8X1cB+4aGMQnIMMH0zD40rSexdkqoQb
	U6btCw2sHN5fgwucgwv5ncWBPTYQIZW7VKSosc075Wqov/zGVGZxd9Fp
X-Gm-Gg: AZFdTZcLQ/2t9QIkusphw37yQ0cZ8THkJ5BQmWieHUBSEH3xt+KWUGE/ShwugMewpxa
	bY2LxuhndHbsfdWoaXk1QqQSNXUDNgWYez8w2+ErhJGppQ7lusG2lAjSEnrCnzm4Cq74Oe0Rk+C
	CQL5RNlpJGwGGftq+SSqWJATsBk0/C318xRmymJl6M/EoYtWsNJDpPvahSoLEHPCeSsZMxg2gxO
	TxZStj3PFpgZqYvIAK+niVLo0PrjYI8PW9grDzthOgG3dxtH98egXrvIHwanKGXTWyntF75FZGT
	Y3BW9k2DYklxzYUOcx9dJL1eDZBry4gg89swABtHT7VMHpmMJPwHLClLsXo82gkgfTrPml7S/Xr
	bC3zwkXAyGf6LDD5k88YBCcOvEqj6JTIUmkup0fD45co7n1HtW27kWgCi19eaq8feF2Iui2A1Jz
	Rf3dTdZBLEvMMYPwsphcp1nvALzOlyZhwYYlJvpEkvwnuepfnZJmjwRs7tDOskRjOe4rY5I2kS3
	6YKsej6uuPdARUaUhjIEw1SEv1E87rbOjgwxF2tQwd3QJUlWUwPS9HXBy+zy5OIEJBftnxmBTpw
	QYDCPjr8W94MwlsLN+UVl6ZN5zYmyG1yNGYKRp3zMRy/+kOdLg==
X-Received: by 2002:a05:7022:3c14:b0:16f:c9db:c5af with SMTP id a92af1059eb24-1b5568a16c2mr34010229c88.11.1796233267230;
        Wed, 02 Dec 2026 09:41:07 -0800 (PST)
Received: from avisirs-lap ([2a09:bac5:3af9:a8c::10d:37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm86478413c88.11.2026.12.02.09.41.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:41:06 -0800 (PST)
From: Atulya Vats <coffeeisworking2409@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Atulya Vats <coffeeisworking2409@gmail.com>
Subject: [PATCH] staging: media: atomisp: replace leading spaces with tabs
Date: Wed,  2 Dec 2026 23:10:38 +0530
Message-ID: <20261202174038.33789-1-coffeeisworking2409@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Replace leading spaces with tabs in function parameter lists in
atomisp_cmd.c to fix checkpatch.pl warnings.

Signed-off-by: Atulya Vats <coffeeisworking2409@gmail.com>
---
 drivers/staging/media/atomisp/pci/atomisp_cmd.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/atomisp_cmd.c b/drivers/staging/media/atomisp/pci/atomisp_cmd.c
index e66a7d1c7..525694646 100644
--- a/drivers/staging/media/atomisp/pci/atomisp_cmd.c
+++ b/drivers/staging/media/atomisp/pci/atomisp_cmd.c
@@ -1884,8 +1884,8 @@ int atomisp_calculate_real_zoom_region(struct atomisp_sub_device *asd,
  * Function to check the zoom region whether is effective
  */
 static bool atomisp_check_zoom_region(
-    struct atomisp_sub_device *asd,
-    struct ia_css_dz_config *dz_config)
+	struct atomisp_sub_device *asd,
+	struct ia_css_dz_config *dz_config)
 {
 	struct atomisp_resolution  config;
 	bool flag = false;
@@ -1919,8 +1919,8 @@ static bool atomisp_check_zoom_region(
 }
 
 void atomisp_apply_css_parameters(
-    struct atomisp_sub_device *asd,
-    struct atomisp_css_params *css_param)
+	struct atomisp_sub_device *asd,
+	struct atomisp_css_params *css_param)
 {
 	if (css_param->update_flag.wb_config)
 		asd->params.config.wb_config = &css_param->wb_config;
@@ -3900,9 +3900,9 @@ enum mipi_port_id atomisp_port_to_mipi_port(struct atomisp_device *isp,
 }
 
 static inline int atomisp_set_sensor_mipi_to_isp(
-    struct atomisp_sub_device *asd,
-    enum atomisp_input_stream_id stream_id,
-    struct camera_mipi_info *mipi_info)
+	struct atomisp_sub_device *asd,
+	enum atomisp_input_stream_id stream_id,
+	struct camera_mipi_info *mipi_info)
 {
 	struct v4l2_control ctrl;
 	struct atomisp_device *isp = asd->isp;
-- 
2.56.1

