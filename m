Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950756;
	b=NWFdLyrdAZ+YFlqoPpnnv6UUfJBoVxjLC2tePp0KWV0UaISUGSd/4F+3vDVMKZT3ZxJh
	 vzd8ibXTYq1wKMJiHKSWLCvoIDq56kYE7eFuKir3UftiDTrHK661jfW6A9UqJE9GQJaLA
	 NeFAzpK0fB2EPJqWZZWmW9WUhM7moMtMttdzO8x3ONz59fGTK4qPcemR/1+jFKUXLPKcr
	 1NbVd3O6Jytto2LC7LDPOnygm6hlCWce4HzqE3VSBcbxYQCUQQUrVIbYtMrdNmZj3WXum
	 Q7GBdjNNjzVfD93yZKkiTyeld8ajZHmshKO/gUbOrHPOqKFXb2tLlDf8HwL1To5r+zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VDCwqn2CDb2I9G7lkC1sLAOjK6Ql2qhluuXnU6TUf7s=;
	b=yKnx9Xw9iZO1J0PJoeG+QrXVEjUzHiLtM4s3+fdSZ7d6kLrl2aFq9SxrfgcTl2rbzplo
	 C0O0+XUihE7YUfsm47+AX1xujwnX+dOb4SyukXgikbgeslDrt3oJo5KpWxtTrJR9ALOwj
	 qOnU6em0VVTX6wU6SLm8CQxVvPfM/6v2QFyZ1fe2i8hj8pcu3ner1lrfKInIapIP1Zx3a
	 EXljlB19CYEcJkecXzRqfak+7TF0bYTQxaHK7uEQxreViv20uVVa/NcMbr6H1nJ8EWWw8
	 C5e0KnPdqOikdkSDNm8NEXCKLTO2AeSpx5OU0k0KKg5m/q1WAqAPeRkYaAH7rVoRJ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4OP7zs4;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7098260A2609
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7098260A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4OP7zs4
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1134189c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950756; x=1797555556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDCwqn2CDb2I9G7lkC1sLAOjK6Ql2qhluuXnU6TUf7s=;
        b=K4OP7zs4M4JKsqHeW9Nh2YXh8+fD/J9q0YPZhtf/pg+hisnPUvp51Y3AIgAqqLDM8I
         mJ1GLVzwdJ1P5QeluKncMCvBLLSWt87IdcZeWXWXmm4efXXTPYQKJgIFk0Fgx1KpDmdO
         efFIdP+ksQV0ApCbUNw8DNpmAVCWqki0A/6uP9UdLOhVi7CJTCWCDk3P3csxX4daVreW
         fDOe/w3PEkwbAqt2jcjGGyGaFC37YHl5KiBSJe/A5MfcoGfpRGGhX2cYzMJ8TWZjGFyE
         fSDseNOEecOUGfPReQ0S+xyx1WlkVnyXdSy08rY7TLg1TUsgoajAMbrqCx/Vr9OG8TkM
         FuHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950756; x=1797555556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDCwqn2CDb2I9G7lkC1sLAOjK6Ql2qhluuXnU6TUf7s=;
        b=SjNbdSTP8hgqXkmD5lwOdKS7nAq0+6REnoHepPECiNRecPO0Iavw4jnMiGLuda4wVE
         rSRSqQg6wcz60ZvoQHtvinnOQaT1OhxH59n3EYILVvsEt43ZegGfX1CUEBG0yInhPH/z
         WMr36Q6AUnH2f3hvRnOq1K4sz3IR2beHInFxuzzIqqq/s2jUj+lL95OYDmXoP43M0Xw1
         XqIi/SzIgHzQsvwILh+MBT1JZewMEioUB/Llaw0/ZtCEbVFjOm8aFN3ddpqBIyeVXCoS
         KEeTPcGvSYghq0e94CUPK7rS1Fc+N9f9DNE2GS0l/5eqwLVNzWknY+JETp73lcf4uYZ8
         6b0Q==
X-Forwarded-Encrypted: i=1; AL+hErG3TTSU0V2fdZR0frTAzb3dSLC0ibsKyl8KJp4iL6pxAd8tEp8vFq1KiG6AjPG0YVz+iu88M+kJ/l7uDxo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7lFNhbQMizEdwsYDWF4aNu3t1wCdKWDd4Sce3jOEBn6+wjecJ
	+Detr59RNZ4P1fFhJ6nqWdGEPFW8y2xLNDQbcL+7GVpy4FMmmKpNzHrC7dkEjw==
X-Gm-Gg: AZFdTZf/ijGYxWzumv55m1g311m+GnfRm1bSx3puORwwGxe7JzNz/9FAJbhPksJ1FS+
	ZrIfOPHGFLulEmgaFZsaDsmUixqj8E3nr4edBHz+nM0fc8NoB8n525j8Sul+qnz+E9FAoVtLlZY
	vE5mB/RKADx8TseNA5da8nG/gKa9U0vDXZj/1jXTBAyPpJiJiw4dpjqc4YFi96L6lzxAbikSLhB
	PPOs7/Q/m3hjZ9M1Gaw7fHpc73mOr0BUAm37qrOdaogYaBdptJbp6ACffJX35o2ghIvxD4f8OuQ
	jLNXravhhDI/jCaHMnJ+lyWiNfdbC7UWsx4DP52yH1ycKYO3JZUxBh2aKubFBOK34dxa/9sFs6i
	+SptilUoxU7DpbdhiDsFFCCoPIrdQf8zkIjK+K5KZiVXRvsTEb0ADkh41JHky9e2HxOpzYO5ein
	1ahbvJziI9aCgMxa4xRDGqXj6typn6fHrglUQEHOOKdKllt3le00HZOsjEBiHyem6fFhi7BfOMX
	YfvfIhZKGRUNWo0El648jNI5DG443HRhSfe+UW9KU0ZylYBvKFba+Rl7HIMzfsYFui4XQZdVMhB
	YwBYy2f0CLXykN7QnwjJ5sHaLEF8BL7HXmYPu2QPRK0I1T6ORhpGpUB0aOSGMzPaK4FLN3wYPqO
	AdiGAkebzWYrbwa6c/DjYowfHPWubOIf1RgHRRM96i4RPuotaF6A=
X-Received: by 2002:a05:701a:cc9b:20b0:1b5:888a:a1a7 with SMTP id a92af1059eb24-1b614da1f36mr1052094c88.19.1796950755492;
        Thu, 10 Dec 2026 16:59:15 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:15 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	stable@vger.kernel.org
Subject: [PATCH 6/6] HID: hid-lenovo-go-s: Retry the device query when setup fails
Date: Thu, 10 Dec 2026 16:59:08 -0800
Message-ID: <20261211005908.1162868-7-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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

cfg_setup() queries the MCU ID, the MCU version, the touchpad
manufacturer, the touchpad firmware version, the IMU manufacturer and
the OS mode. If any of them fails, the work item returns and
registration never runs. The gamepad configuration attributes and the
RGB LED then stay missing for as long as the device is bound.

The MCU is not ready the moment probe ends. hid_gos_cfg_probe() defers
the first query for that reason, and a query can still fail on the
first attempt.

Move the queries to cfg_query_device() so they return an error code and
let cfg_setup() re-queue the work item up to GO_S_MAX_SETUP_RETRIES
times with a growing delay, 75 ms multiplied by the attempt number. The
existing per-query log names the query that failed on each attempt, and
one more log reports that setup gave up. A successful sequence clears
the count, and the count survives suspend, so a resume spends one more
attempt on a dead MCU instead of a fresh set of five.

Fixes: 8f456881ba40 ("HID: hid-lenovo-go-s: Move attribute init to after device query")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 52 ++++++++++++++++++++++++++---------
 1 file changed, 39 insertions(+), 13 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 6069007a6c6a..c40516f198f2 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -32,6 +32,7 @@
 
 #define GO_S_CFG_INTF_IN	0x84
 #define GO_S_PACKET_SIZE	64
+#define GO_S_MAX_SETUP_RETRIES	5
 
 struct gos_cfg_drvdata {
 	/* MCU General Variables */
@@ -41,6 +42,7 @@ struct gos_cfg_drvdata {
 	bool orphan_ack_pending;
 	struct mutex cfg_mutex; /*ensure single synchronous output report*/
 	int cmd_status;
+	int setup_attempts;
 
 	/* Gamepad Variables */
 	u8 gp_auto_sleep_time;
@@ -1515,50 +1517,43 @@ static struct mc_subled gos_rgb_subled_info[] = {
 	},
 };
 
-static void cfg_setup(struct work_struct *work)
+static int cfg_query_device(struct gos_cfg_drvdata *drvdata)
 {
-	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
-	struct gos_cfg_drvdata *drvdata = container_of(dwork, struct gos_cfg_drvdata,
-						       gos_cfg_setup);
-	bool gp_registered, rgb_registered;
 	int ret;
 
-	if (!drvdata)
-		return;
-
 	/* MCU */
 	ret = mcu_property_out(drvdata->hdev, GET_MCU_ID, FEATURE_NONE, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev, "Failed to retrieve MCU ID: %i\n",
 			ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_VERSION, FEATURE_NONE, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev, "Failed to retrieve MCU Version: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_PL_TEST, TEST_TP_MFR, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve Touchpad Manufacturer: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_PL_TEST, TEST_TP_VER, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve Touchpad Firmware Version: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_PL_TEST, TEST_IMU_MFR, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve IMU Manufacturer: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_GAMEPAD_CFG, FEATURE_OS_MODE,
@@ -1566,9 +1561,40 @@ static void cfg_setup(struct work_struct *work)
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve OS Mode: %i\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static void cfg_setup(struct work_struct *work)
+{
+	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
+	struct gos_cfg_drvdata *drvdata = container_of(dwork, struct gos_cfg_drvdata,
+						       gos_cfg_setup);
+	bool gp_registered, rgb_registered;
+	int ret;
+
+	if (!drvdata)
+		return;
+
+	ret = cfg_query_device(drvdata);
+	if (ret) {
+		/* The MCU may answer late right after enumeration. */
+		drvdata->setup_attempts++;
+		if (drvdata->setup_attempts < GO_S_MAX_SETUP_RETRIES) {
+			schedule_delayed_work(&drvdata->gos_cfg_setup,
+					      msecs_to_jiffies(75 * drvdata->setup_attempts));
+			return;
+		}
+
+		dev_err(&drvdata->hdev->dev, "Giving up on device setup after %d attempts\n",
+			drvdata->setup_attempts);
 		return;
 	}
 
+	drvdata->setup_attempts = 0;
+
 /* Pairs with smp_store_release from below */
 	gp_registered = smp_load_acquire(&drvdata->gp_registered);
 	if (gp_registered)
-- 
2.56.1

