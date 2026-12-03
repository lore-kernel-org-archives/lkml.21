Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291248;
	b=kO85xL3zArZwH60ZuMF+64OXhkuqg8rfySVvkkNKkyapRfQ7FrvOpwa6ykAZiIBatTEB
	 DiSzLd8wIJMR9BwF2ZjbQ/h+74sm4/iHxUy/9ajo+li85bvBrPtuh/TMd+oT95tKl2Cve
	 J3D5MfeMifOH3k/tZq1yzdAyrH7Htje/THE6py2hTLV8vG92064XwahelnJ5SdTpVJKYp
	 QBLExw97YU7ja7YjGQPW79C3M1EGogsM2lWzUpQ1K/iNadDs+s7vnGjuoVp69a20s+lAr
	 CD+Yb2ZVQaHEyAb1tJbv8uxO3Ahl0dKAhdL+u+IXAA+OhproT4Z1eGsOofyKUJ9GjcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291248;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KUtANULpqNCQhmUnW6K/us+MDV4H/fnUrSaowblAKF4=;
	b=XYaC9cVwqkPgk3l1WPdmI1bpNniNygg5jIDvm9ruGZfpo0AgAAp/5oc+BD0UMm6JqKj4
	 gmHUst2+3vVWqhJ3KHKBnnNEsiSIFoT+yhAjE5Eh6pfv1CLWnUDOmPnso+ThBcneWZnmw
	 8CYq4/J85f/QaYDa8lpKF/1arursoyMwK4k/1U1wX9qURxg3WGZ6ymolCX0vDvwZRwfwS
	 q/FUiKHI7sdS1ee3ri29kDinxynaJbTfW76gpfdM8ollk0C1yleWHnZAkuZK756RfxoVh
	 VgOnyzwz6xKTXeZRzATMEzXzFSk87jAbdjYeXx1oXPI64nhee7J/l7cL8ZM85ae7TSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ir53tvrO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TO+1ZGgB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7486A606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7486A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ir53tvrO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TO+1ZGgB
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36keFT1388744
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 09:47:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KUtANULpqNCQhmUnW6K/us
	+MDV4H/fnUrSaowblAKF4=; b=Ir53tvrOL44uKphWA1msi1FZ1CJ0U2wNcpIsii
	ugC+Icqpfsf3bh7UvIweJ/fkSIDnjFTufOLvXek2VUmtvVMuh/82WxVvbbJAAaXw
	1Wm5JurJ9hZmJN54MaYI5M+qycMDw0Yxvx95CsMtpYjVC8tdjeJht7gLE2RRrBX+
	DC37XRrP2EIUvtH0Pvw5/tZFJmwMbaiOP0XKgIdKnObwjQuj7XriJp/y/gRY5i9l
	0SV4c/T2QSR7q9tu3zMswj3Ak1SCquxTEBPx2i0s1oaVPBkyI6UP4Pwz6eReVdXe
	idECSWYgSSwDDhwWU8RVePF/ChZ/2UZ5ToSbYTnDTcgOGMkg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f28qrc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:47:27 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b852fdd55aso7054522b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:47:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796291247; x=1796896047; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KUtANULpqNCQhmUnW6K/us+MDV4H/fnUrSaowblAKF4=;
        b=TO+1ZGgBpToC0YJ02FD7fdLZ3AuZeeqKomOrU9RN9SyOTMs1Xe/IRjMWLmXRQdQVkA
         mDXWyURl/rCl0jPn/ei30kEI66wqngZwWWZkAkCa0BBmxjVSr4yyEUPAnBiSJMoGNiB3
         0GDNl3sNr80RQoTITaXMOja4QK2sWEKqDVzt4pjK8Axe/sDpErKTLaDkscm+gHfrbGY3
         dlf9wNmNAyaPY0LJOYmBNLfY0AXWQabiuI9LodcP3PyOGQJ3qDCgzQd5ZonLBqEm8VuA
         t5N7otzu62neUccblFvrAJQbPZaIWCK1CcFzEn2GA0NWLEXnXusycTPaYA1ve9ryay0C
         PFJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291247; x=1796896047;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KUtANULpqNCQhmUnW6K/us+MDV4H/fnUrSaowblAKF4=;
        b=obeIEWzVUdu5shRwsQnUT5RsdfvFwCdopooCkCClhk0qwFOvo4XdiGPapNnsMTYAHC
         IIctXa8J9rNLCHW5i2tQcNEea9UPLH0KLOEkXJWAnUGMPUNm1FTgoMG8oHbFLtZ6gXXA
         EUN0BBM2HydbCfR4UFNaiq2GeovChltmNqsIGQnsmMR0P3FTwl+moc0DQhtltLfZ15lG
         5HhFmA4ZZNnwd3owSuZ1mVisIiW6YBygWg1lzC0m9KPYFGlZ023UU00B9oJc3XW+7dSq
         L3dDaYzKoiKTTts219/LED34odx5IFqLQArybX679ZWjTPcH9NVRubFoIEZXhaqYANxS
         6rGg==
X-Gm-Message-State: APuU4Z/2Bv+1V8KWk4wLcoUl3vWZgtz+l1YtsOpc4gNT14q6/3/QybvW
	XpLQHEXOL6kZYGYRBFk5aiwInI5tUah7lL+vww/OaCHYp5CEVzl/YNuZRtCv2NwPlmjLSJD0T23
	iJ4V1nHDVeBjh63IUOi53w5vanG7R4vFhNUtQ0pzlRq19S99WbwHqEAHCAlGon6EkF+zg3EtpvE
	o=
X-Gm-Gg: AZFdTZcwfMmmBQSsR2X7Zb0fK2qYtyDR6yGwFSxCQ6/Q6oMyBJZxBbwz4BTSt4mZhjH
	eZdwLrgz5zQBW8hq9UvqUd9CUsKTXtQJ729i5Hp2+IceCFsk8J2z8J3sHCPuMhg3R8/pt3cXMMh
	BSx0NwSC4tYB4yQzLjIUb5gYktwtCaGCLCSc3YN+xCrl80+hWb4NQ5ZxI5uY01zxAOgha0tuXr5
	3vXsiLDUIbwSP9kOz4M43h7INy6MQoxKYlNQTxdd3TlJz1lotugGQcPXkxlMmOhH0pWjA+BYVCJ
	WxiIHdy2iz1TDSnSPDFoQXxsLvbeLnPmeZJglIBeTzuUqD+b9W2haKSMeIMTePaMJ0gYsXTbbTV
	Zu2lNduTFwtIm3nc6+RYYawc88J1nntDJRjlU/tti4fnyjGUN6VNmBi5X66rqNwMOwz83sbIZ0w
	GtUQ==
X-Received: by 2002:a05:6a00:2389:b0:8b3:bf6b:6d2d with SMTP id d2e1a72fcca58-8c87c38b46dmr42159892b3a.34.1796291246611;
        Thu, 03 Dec 2026 01:47:26 -0800 (PST)
X-Received: by 2002:a05:6a00:2389:b0:8b3:bf6b:6d2d with SMTP id d2e1a72fcca58-8c87c38b46dmr42159874b3a.34.1796291246074;
        Thu, 03 Dec 2026 01:47:26 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cbe173453dsm20091915b3a.25.2026.12.03.01.47.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:47:25 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:17:07 +0530
Subject: [PATCH] reset: gpio: recreate auxiliary device when backing GPIO
 chip is replaced
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-ak-gt-reset-gpio-aux-recreate-v1-1-7795ec3fcbd9@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJo6EWsC/yXMQQrCMBAF0KuUWTvQRI3iVcTFmP7GUWjLJJVC6
 d2Nunybt1KGKTJdmpUMb806DhVu11B8yJDA2lWTb31wvt2zvDgVNmQUTpOOLPNSGQ1SwOej6yC
 n4A99oHpMhl6X33+9/Z3n+xOxfFPatg9pncVkgQAAAA==
X-Change-ID: 20261203-ak-gt-reset-gpio-aux-recreate-851dea7624f6
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfXwrbDUe1r7lKg
 NpD8ytYulEftoMIDEs7jZbpShleDo293lhb1ml4fjiBD0F14Dqq3opEPQUt+zqUun1F8TlyzCZ5
 Vsh2A1IfVUeEzKd1JX3IfEkuJQRLreM8Bgh7gQ7dXXPa2WqEU3ewtjQhkUa00AUHhG2RQ/X4C/h
 8kM4T1mM3qVI1EmuFqyNX6b1oXz0B5W/oxYATErlT+K3ehhQvArZoFjmzbSRgBuZqQf2wEOU983
 /An7Z50zqwXzseTBZJezUd+CnYwWEuYfYU2djkpFm1j+DT/fjr3a5qpIv27rR1a3dXbEUeglg36
 6onFS4Wb95ll+lfznPRnuLCiQ+lfuZYUeVx6LSbWK+l/kfgvok76nLcGx7vMYxgwdgljOKDPv4g
 KEt7AmsKzQkmH+mkMXAHfEkTD4X6dq0kLlItAqlYeK9Ro1VjVa3e6gHESiSQjgRz55hD621b2Sm
 zLQtg2lUfkyv1Yp1Y9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfXztt1hOMk+1Ga
 blWFm7lucadHNQ3WfZvsR3j4PYfkfVbqF5PPZtO00kt+jFnucAS6Lwdzd2vLNSFtKwIzT20n/uA
 MQP/h222WeqQXcIf5/Vo8FJk6E8FEmY=
X-Proofpoint-ORIG-GUID: -v0_jJn8o_biWwRuvYVbjsdbu9Zm6aUB
X-Proofpoint-GUID: -v0_jJn8o_biWwRuvYVbjsdbu9Zm6aUB
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b113aaf cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=yL8WTF09K83jk9p690QA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030038

The reset-gpio auxiliary device is parented to the GPIO chip that
provides the reset line. A GPIO provider can be removed and later
recreated on the same firmware node, while the reset-gpio lookup entry
remains.

During an ADSP restart this can happen when the GPIO provider is removed
and registered again. The current code reparents the existing auxiliary
device using device_del() followed by device_add(), but device_del()
marks the underlying struct device dead. Re-adding the same device does
not clear that state, so it cannot bind again.

Delete and release the old auxiliary device when its GPIO provider
changes, then allocate and register a new one against the new parent.
Keep the allocated ID in the lookup entry so it remains stable across
auxiliary-device recreations.

If that recreation fails, the lookup entry is left with no auxiliary
device. Treat a NULL auxiliary device the same as a provider change on
the next lookup, instead of dereferencing it, so the device is simply
recreated again rather than crashing.

Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
This is a single, standalone fix in the reset-gpio auxiliary device
code; it does not depend on anything else and has no series
relationship to other work I have sent.

I ran into this while testing SoundWire controller/peripheral restart
on a QCM6490-based board, where a GPIO-backed reset line's chip gets
torn down and replaced across an audio-subsystem restart. The second
replacement left the reset-gpio auxiliary device permanently unbound,
even though its probe function ran again without error.

While fixing that, I also found and fixed an adjacent failure-recovery
gap: if the auxiliary-device recreation itself fails, the next lookup
for the same GPIO provider would dereference a NULL auxiliary device.
---
 drivers/reset/core.c | 57 +++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 41 insertions(+), 16 deletions(-)

diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 0bff49d9b558..3d9c936d8021 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -87,13 +87,16 @@ struct reset_control_array {
  * @ref_args: Reference to the reset controller with all the args like GPIO number
  * @swnode: Software node containing the reference to the GPIO provider
  * @list: list entry for the reset_gpio_lookup_list
- * @adev: Auxiliary device representing the reset controller
+ * @adev: Auxiliary device for the current GPIO provider, or NULL if it still
+ *        needs to be (re)created
+ * @id: Auxiliary device ID kept across provider replacements
  */
 struct reset_gpio_lookup {
 	struct fwnode_reference_args ref_args;
 	struct fwnode_handle *swnode;
 	struct list_head list;
-	struct auxiliary_device adev;
+	struct auxiliary_device *adev;
+	int id;
 };
 
 static const char *rcdev_name(struct reset_controller_dev *rcdev)
@@ -1022,20 +1025,21 @@ static void reset_control_put_internal(struct reset_control *rstc)
 
 static void reset_gpio_aux_device_release(struct device *dev)
 {
-	WARN(1, "reset-gpio device %s should never have been removed", dev_name(dev));
+	kfree(to_auxiliary_dev(dev));
 }
 
+/* Recreate the auxiliary device when the GPIO provider changes. */
 static int reset_create_gpio_aux_device(struct reset_gpio_lookup *rgpio_dev,
 					struct device *parent)
 {
-	struct auxiliary_device *adev = &rgpio_dev->adev;
-	int ret, id;
+	struct auxiliary_device *adev;
+	int ret;
 
-	id = ida_alloc(&reset_gpio_ida, GFP_KERNEL);
-	if (id < 0)
+	adev = kzalloc_obj(*adev);
+	if (!adev)
 		return -ENOMEM;
 
-	adev->id = id;
+	adev->id = rgpio_dev->id;
 	adev->name = "gpio";
 	adev->dev.parent = parent;
 	adev->dev.platform_data = &rgpio_dev->ref_args;
@@ -1044,20 +1048,28 @@ static int reset_create_gpio_aux_device(struct reset_gpio_lookup *rgpio_dev,
 
 	ret = auxiliary_device_init(adev);
 	if (ret) {
-		ida_free(&reset_gpio_ida, id);
+		kfree(adev);
 		return ret;
 	}
 
 	ret = __auxiliary_device_add(adev, "reset");
 	if (ret) {
 		auxiliary_device_uninit(adev);
-		ida_free(&reset_gpio_ida, id);
 		return ret;
 	}
 
+	rgpio_dev->adev = adev;
+
 	return 0;
 }
 
+static void reset_destroy_gpio_aux_device(struct reset_gpio_lookup *rgpio_dev)
+{
+	auxiliary_device_delete(rgpio_dev->adev);
+	auxiliary_device_uninit(rgpio_dev->adev);
+	rgpio_dev->adev = NULL;
+}
+
 static void reset_gpio_add_devlink(struct fwnode_handle *fwnode,
 				   struct reset_gpio_lookup *rgpio_dev)
 {
@@ -1071,7 +1083,7 @@ static void reset_gpio_add_devlink(struct fwnode_handle *fwnode,
 	 */
 	consumer = get_dev_from_fwnode(fwnode);
 	if (consumer) {
-		if (!device_link_add(consumer, &rgpio_dev->adev.dev,
+		if (!device_link_add(consumer, &rgpio_dev->adev->dev,
 				     DL_FLAG_AUTOREMOVE_CONSUMER))
 			pr_warn("Failed to create a device link between reset-gpio and its consumer");
 
@@ -1150,19 +1162,24 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 
 	guard(mutex)(&reset_gpio_lookup_mutex);
 
+	parent = gpio_device_to_device(gdev);
+
 	list_for_each_entry(rgpio_dev, &reset_gpio_lookup_list, list) {
 		if (fwnode_reference_args_equal(args, &rgpio_dev->ref_args)) {
-			/*
-			 * Already on the list, create the device link
-			 * and stop here.
-			 */
+			/* Recreate the auxiliary device if the provider changed. */
+			if (!rgpio_dev->adev || rgpio_dev->adev->dev.parent != parent) {
+				if (rgpio_dev->adev)
+					reset_destroy_gpio_aux_device(rgpio_dev);
+				ret = reset_create_gpio_aux_device(rgpio_dev, parent);
+				if (ret)
+					return ret;
+			}
 			reset_gpio_add_devlink(fwnode, rgpio_dev);
 			return 0;
 		}
 	}
 
 	lflags = GPIO_PERSISTENT | (flags & GPIO_ACTIVE_LOW);
-	parent = gpio_device_to_device(gdev);
 	properties[prop++] = PROPERTY_ENTRY_STRING("compatible", "reset-gpio");
 	properties[prop++] = PROPERTY_ENTRY_GPIO("reset-gpios", parent->fwnode, offset, lflags);
 
@@ -1171,6 +1188,12 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 	if (!rgpio_dev)
 		return -ENOMEM;
 
+	rgpio_dev->id = ida_alloc(&reset_gpio_ida, GFP_KERNEL);
+	if (rgpio_dev->id < 0) {
+		ret = rgpio_dev->id;
+		goto err_free_rgpio_dev;
+	}
+
 	rgpio_dev->ref_args = *args;
 	/*
 	 * We keep the fwnode_handle reference, but ref_args.fwnode is put at
@@ -1198,6 +1221,8 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 	fwnode_remove_software_node(rgpio_dev->swnode);
 err_put_fwnode:
 	fwnode_handle_put(rgpio_dev->ref_args.fwnode);
+	ida_free(&reset_gpio_ida, rgpio_dev->id);
+err_free_rgpio_dev:
 	kfree(rgpio_dev);
 
 	return ret;

---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261203-ak-gt-reset-gpio-aux-recreate-851dea7624f6

Best regards,
--  
Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

