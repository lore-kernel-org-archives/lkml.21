Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998560;
	b=uYvxHWgabflizjDXLt01LDSWtZWKxWfNxMy1S5WovGeBsYp7Ss9jwiBOGcytzf/R+unm
	 x8zhHoHVTDUoyBoDvltZUHYdQVO0ulRnAR0SI823eGntQz5+h3O56nQKHUPxV9pE+9Yh8
	 KIdnz1k+BtPaCVLPV0SLqF7l5Q6uEeEJcnbZLEuzE6wHBGaQFB0ZLAX4sXxVt8LMwx6te
	 MxIotcsbAZ7RGsF/cvHSvPpR89PMVMjSqaNxGWpgthyEA5jk1A8PBN4Xo7aCf6+aru0kc
	 qqg86D9sK5nA+ybSEiAWQ7QaK1caB+Foib+3TA/nf913drZDgBZ50MKJ4pkL4OpvP3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8E6yiamp5aatbYW+S6sl7nIQK/8Z9rLXDJ7QiPKvQbk=;
	b=5p7R70XkViDIyz+vs2wxnoU/RfSto76aDxXIDyjAwP/v5aMbyDEBCH/RW46hpXgizjUX
	 52RJneInpgtIMtF6TqcliC1e5G3CYvkOtACQBfCMvJetcrDBWZqKnIzi079jmv8UWRoh+
	 s96cB/vdw5QZIqnfZgptHXKW3G6qQ2GlePkAW6eN3j8QvyCrclvYCUm+A8o1jWwHl+KjW
	 9jjWS19twLDGR1DwQB9S0lIsGe3bR/LWTBCfxkotBLQzxfdBNLIeLTN3k4xagy+/G5m4D
	 ZWANDAobkLJDYJQyP0uI5uctIo6qGoUClWoYv73oPqnom8uHOdfMvVOtD6BFAwoJbfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTq0uLNg;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4328E606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4328E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTq0uLNg
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso8178145e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998559; x=1797603359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8E6yiamp5aatbYW+S6sl7nIQK/8Z9rLXDJ7QiPKvQbk=;
        b=XTq0uLNgd7OpXFZMEy4AUKwpvoc/a1rhv0IOydM0YsL3FLAVr2dX1a5i3wLbT8Sj3r
         baBVzOfmE95tx1B72hJNxJidohpDp0bqIKu6V/djtbLjm3s/tmANOvNBtSm8Gn47Ekya
         10z+ozAG5nsKrKSrWsCsbtm09uavXYSp1OvYTx80H5KaN3meDLYkbtuxsFCAi+h+Y2xo
         cRFB0z0kvmdjD4APDuJKYjxAHhBllGL2NvCndDvJmx49XfeNX6i9IZ7O7/bJfE3UKBYE
         aKC5CfU0W2kmOc9/1etbzgis3xe5Em7sNrjIS+4qrgDkUS5n2wa7xH22/E9ocUw/sKq1
         KIbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998559; x=1797603359;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8E6yiamp5aatbYW+S6sl7nIQK/8Z9rLXDJ7QiPKvQbk=;
        b=LTYBbPTgs4qG9Ti5MU/5hsnkpBaYOV0WCeaWl+tev04ilqfsRVgzqlEzAOqVThWt4C
         TzP2af8Uwg3cppy4OpWmy3WlnrZGg0EnMphjqz5kOkgvXs9iF3dE5a6+vELl9ifYs9Y+
         zHSrBnMA2k4rvNcJgrHu4A1Fr/9SMnMuAZeS3GgEsgNZ0ZysN2D7CosvFc5QJXcsfY83
         IOAZyl6DKewtOPVvmt00zLmznRMFYeePgdGTP2UEjgzpCag/Ha/lmp8oeD268qzQD68V
         cv356gaxL1IR9iJsjEoGa9iMPPkHpzoe7BnAeWJU3cKxPdBrxw0NbDsoYyqfe+6cutX6
         n73Q==
X-Forwarded-Encrypted: i=1; AL+hErEy7PhK1lVH2VXIOIJjVoIfiJ8hxzlyeF4zfixXZJZZNek+Y0p/QCGTON/uKJqdi5M7XbkLzJQbR19dyZQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Icek+7jj5bwnhF0jePm74/4QcESEpUYMDKlbapyQbFUx3YyXJ
	OppOh8uzaN8r5cu3dZAr8UAMchZIV2UTV4Pxl5P40icJyQi+Vr3xyCgW
X-Gm-Gg: AZFdTZe6x/Y587PWDhT9ROioqWyHHYjewkKpRU8UYwMLCNTJ/qGLec43hX/ILlqkI3a
	aNpZw8R0bRCP2202pPxjuJKjLMLZ43++XYh4hlgv4WLASe0HHPj//DMCekR2eFB1AOd2oUcpLdx
	020yt+0YfZ46vn3zD9nz0SOjn2Zm4jL+vnFGnc/zVGFl1KI13d6xchrL8UH6jfJ7RfsyHzhat70
	XAJWVDyjKcgsv4ZZV9posnoBzjkffcS/EKAy0QvTNm3xSeEVqoeAr4d+oxiZslpL0M7oFzvwkEx
	hFYNckURA0XpRD0+b4tiYSncJY6q3da+FQUcUMgEoNygM1Grr+IzvJ8cikZZR2Eve9v0VDzG8vx
	UswURXMheeMmMr06dRUuKHuJ7DeXu9LCUL+E05VbRzPnHzJXZ1v5x2GvaPKgpcWWqEXBWTMWtAO
	3uvq1wKZVLjn5hlgurWAuh50IA0pnGQhnw3b0Y/3npBg9VqX5/nXZC6hfNyu6cgS2L1EVErVJOJ
	H/asceO0PD2J6yFDr/G1uX0OanZGFWuBgFlmhx0m8CbP3Rq+x7ak9LM/A/xzYWVWnqVjIyoUud/
	VCSOGoPWntlHX79QyMdYLdsbYD2uKNI8hrdB2JZ/PcCjmocMFpO9UGsPQu3806R0QnjlJDHU7a5
	XihEHC71SfTaI1NRCzJJQpA/p0kFKl+6mtIbNWfDlax8XlViXpYmpJFKbTl2HFA==
X-Received: by 2002:a05:600d:d:b0:4bc:4e6:6a6a with SMTP id 5b1f17b1804b1-4bc279c5cffmr48599145e9.3.1796998558560;
        Fri, 11 Dec 2026 06:15:58 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm51928705e9.0.2026.12.11.06.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:15:58 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Rong Zhang <i@rong.moe>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Subject: [PATCH] platform/x86: lenovo-wmi-other: Expose fan sensors without Fan Test Data
Date: Fri, 11 Dec 2026 15:15:53 +0100
Message-ID: <20261211141553.762523-1-karpenkovladyslav227@gmail.com>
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

Currently lwmi_om_hwmon_add() hides every fan channel that lacks
min_rpm/max_rpm from LENOVO_FAN_TEST_DATA unless expose_all_fans=1 is
passed. This hides dummy fans on devices that provide Fan Test Data
and broken fan entries on devices where GetFeatureValue() fails, but it
also hides working read-only fan RPM telemetry on laptops without
usable Fan Test Data.

For example, on Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW),
LENOVO_CAPABILITY_DATA_00 advertises fan RPM attributes 0x04030001 and
0x04030002 with capability 0x07 (VALID|GET|SET), and GetFeatureValue()
returns live RPM values (EC0.FA1S * 100 and EC0.FA2S * 100). However,
capdata00 does not advertise Fan Test (0x04050000), the
LENOVO_FAN_TEST_DATA GUID is absent, and SetFeatureValue() for those
attributes is a no-op returning 0. As a result, fan monitoring is
hidden by default and the driver logs:

  fan reporting/tuning is unsupported on this device

Track whether a non-empty Fan Test Data list was delivered. When it is
present, keep hiding channels absent from it so dummy fans remain
hidden. When no usable Fan Test Data list is available and
expose_all_fans is not set, probe readable channels via
GetFeatureValue():
- Also treat U32_MAX (0xFFFFFFFF) in lwmi_om_fan_get_set() as -EIO,
  since some Lenovo firmware signals unavailable fan RPM with all-ones.
- If the probe fails, hide the channel as before.
- If the probe succeeds, clear LWMI_SUPP_SET and expose the channel
  read-only (fanX_input and fanX_div only). Clearing LWMI_SUPP_SET
  preserves the existing module parameter contract so that
  relax_fan_constraint=1 alone cannot expose an unverified or stubbed
  fanX_target without expose_all_fans=1.

Note that the GetFeatureValue() probe only filters WMI/ACPI evaluation
errors and U32_MAX sentinel responses; it cannot distinguish a firmware
returning 0 as a stub from a legitimately stopped fan, so this relies
on capdata00 GET capability when Fan Test Data is unavailable.

Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
---
Notes:
- Independent of the zero-valued firmware_attributes patch (both apply in
  either order on pdx86/review-ilpo-next f5982feac39a; this patch also
  applies cleanly to for-next).
- Live-tested on Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW, capdata00 has
  0x04030001/0x04030002 = 0x07, no 0x04050000, no FAN_TEST_DATA GUID) with
  an equivalent v7.3.6 backport across all parameter combinations:
    * default: RO fan{1,2}_{div,input} (live 1900->2900 RPM), no warnings
    * relax_fan_constraint=1: RO only, no fanX_target (only the expected
      unconditional "fan RPM constraint relaxed" warning)
    * expose_all_fans=1: RO + "fan tuning disabled due to missing RPM
      constraint" warning
    * expose_all_fans=1 relax_fan_constraint=1: fan{1,2}_target (0644)
      exposed (note: SetFeatureValue is a no-op returning 0 on this BIOS)
    * sysfs unbind/bind cycle of DC2A8805-...-25: clean re-registration
  Compile-tested with W=1 on review-ilpo-next.
- Question for Rong Zhang / Derek J. Clark: are there known models without
  LENOVO_FAN_TEST_DATA whose capdata00 advertises dummy fan channels that
  return 0 on GetFeatureValue()? If so, happy to narrow this fallback
  (e.g. DMI allowlist) instead.
 .../wmi/devices/lenovo-wmi-other.rst          |  5 ++

 drivers/platform/x86/lenovo/wmi-other.c       | 69 ++++++++++++++++---
 2 files changed, 65 insertions(+), 9 deletions(-)

diff --git a/Documentation/wmi/devices/lenovo-wmi-other.rst b/Documentation/wmi/devices/lenovo-wmi-other.rst
index 011054d64..d39bfae3d 100644
--- a/Documentation/wmi/devices/lenovo-wmi-other.rst
+++ b/Documentation/wmi/devices/lenovo-wmi-other.rst
@@ -46,6 +46,11 @@ The following HWMON attributes are implemented:
  - fanX_input: current RPM
  - fanX_target: target RPM (tunable, 0=auto)
 
+When LENOVO_FAN_TEST_DATA is unavailable or provides no usable data,
+readable fan channels are exposed read-only (fanX_div and fanX_input)
+by default; fanX_target remains hidden unless both expose_all_fans and
+relax_fan_constraint are set.
+
 Due to the internal RPM divisor, the current/target RPMs are rounded down to
 its nearest multiple. The divisor itself is not necessary to be a power of two.
 
diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index 60c8a03f6..32562d70a 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -202,6 +202,7 @@ struct lwmi_om_priv {
 	struct {
 		bool capdata00_collected : 1;
 		bool capdata_fan_collected : 1;
+		bool has_fan_test_data : 1;
 	} fan_flags;
 
 	enum power_supply_charge_behaviour charge_behaviour;
@@ -211,19 +212,25 @@ struct lwmi_om_priv {
 };
 
 /*
- * Visibility of fan channels:
+ * Visibility of fan channels (assuming required GET/SET capability bits):
  *
- * +-------------------+---------+------------------+-----------------------+------------+
- * |                   | default | +expose_all_fans | +relax_fan_constraint | +both      |
- * +-------------------+---------+------------------+-----------------------+------------+
- * | canonical         | RW      | RW               | RW+relaxed            | RW+relaxed |
- * +-------------------+---------+------------------+-----------------------+------------+
- * | -capdata_fan[idx] | N       | RO               | N                     | RW+relaxed |
- * +-------------------+---------+------------------+-----------------------+------------+
+ * +-------------------------+---------+------------------+-----------------------+------------+
+ * |                         | default | +expose_all_fans | +relax_fan_constraint | +both      |
+ * +-------------------------+---------+------------------+-----------------------+------------+
+ * | canonical               | RW      | RW               | RW+relaxed            | RW+relaxed |
+ * +-------------------------+---------+------------------+-----------------------+------------+
+ * | -capdata_fan (RO probe) | RO      | RO               | RO                    | RW+relaxed |
+ * +-------------------------+---------+------------------+-----------------------+------------+
+ * | -capdata_fan[idx] / err | N       | RO               | N                     | RW+relaxed |
+ * +-------------------------+---------+------------------+-----------------------+------------+
  *
  * Note:
  * 1. LWMI_ATTR_ID_FAN_RPM[idx].supported is always checked before exposing a channel.
- * 2. -capdata_fan implies -capdata_fan[idx].
+ * 2. When no usable Fan Test Data list is delivered, readable channels that pass a
+ *    GetFeatureValue() probe are exposed read-only by default (LWMI_SUPP_SET cleared).
+ * 3. When a Fan Test Data list is delivered, channels absent from it are treated as
+ *    dummy fans and hidden unless expose_all_fans is set.
+ * 4. expose_all_fans bypasses the GetFeatureValue() probe.
  */
 static bool expose_all_fans;
 module_param(expose_all_fans, bool, 0444);
@@ -279,6 +286,8 @@ static int lwmi_om_fan_get_set(struct lwmi_om_priv *priv, int channel, u32 *val,
 		return err;
 
 	if (!set) {
+		if (retval == U32_MAX)
+			return -EIO;
 		*val = retval;
 		return 0;
 	}
@@ -488,6 +497,39 @@ static const struct hwmon_chip_info lwmi_om_hwmon_chip_info = {
 	.info = lwmi_om_hwmon_info,
 };
 
+/**
+ * lwmi_om_fan_probe_ro() - Probe a fan channel for read-only reporting
+ * @priv: Driver private data
+ * @channel: Fan channel index (0-based)
+ *
+ * When no usable Fan Test Data list is available, verify that reading the
+ * channel via GetFeatureValue() succeeds before exposing it read-only.
+ * Note that this filters WMI/ACPI evaluation errors and U32_MAX sentinel
+ * values, but cannot distinguish a firmware returning 0 as a stub from a
+ * stopped fan.
+ *
+ * Return: true if the channel can be exposed read-only, false otherwise.
+ */
+static bool lwmi_om_fan_probe_ro(struct lwmi_om_priv *priv, int channel)
+{
+	u32 rpm;
+	int err;
+
+	if (!(priv->fan_info[channel].supported & LWMI_SUPP_GET))
+		return false;
+
+	err = lwmi_om_fan_get_set(priv, channel, &rpm, false);
+	if (err) {
+		dev_dbg(&priv->wdev->dev, "fan%d read probe failed (%d)\n",
+			LWMI_FAN_ID(channel), err);
+		return false;
+	}
+
+	dev_dbg(&priv->wdev->dev, "fan%d read probe succeeded (%u RPM), exposing read-only\n",
+		LWMI_FAN_ID(channel), rpm);
+	return true;
+}
+
 /**
  * lwmi_om_hwmon_add() - Register HWMON device if all info is collected
  * @priv: Driver private data
@@ -521,6 +563,12 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
 
 		if (!expose_all_fans &&
 		    (priv->fan_info[i].min_rpm < 0 || priv->fan_info[i].max_rpm < 0)) {
+			if (!priv->fan_flags.has_fan_test_data &&
+			    lwmi_om_fan_probe_ro(priv, i)) {
+				priv->fan_info[i].supported &= ~LWMI_SUPP_SET;
+				continue;
+			}
+
 			dev_dbg(&priv->wdev->dev, "missing RPM constraint for fan%d, hiding\n",
 				LWMI_FAN_ID(i));
 			priv->fan_info[i].supported = 0;
@@ -592,6 +640,7 @@ static void lwmi_om_fan_info_init(struct lwmi_om_priv *priv)
 
 	priv->fan_flags.capdata00_collected = false;
 	priv->fan_flags.capdata_fan_collected = false;
+	priv->fan_flags.has_fan_test_data = false;
 }
 
 /**
@@ -630,6 +679,8 @@ static void lwmi_om_fan_info_collect_cd_fan(struct device *dev, struct cd_list *
 	if (!cd_fan_list)
 		goto out;
 
+	priv->fan_flags.has_fan_test_data = true;
+
 	for (i = 0; i < LWMI_FAN_NR; i++) {
 		err = lwmi_cd_fan_get_data(cd_fan_list, LWMI_FAN_ID(i), &capdata_fan);
 		if (err)

base-commit: f5982feac39a9181dfacf83bd3ee93b6ec79c14c
-- 
2.56.1

