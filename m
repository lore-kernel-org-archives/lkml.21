Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879451;
	b=Ce7n3U4RWrrkNn6H7bVWpweDdOPcDztF5N2kDqv24FlZ6X2PXuKmpF0zi1z6smcyiQAe
	 AawhvlC97HQXYAnMO95OEeMdqXIKramnKfocEOtGlDiM5SyO8zzIPWq7t8D7QRujmcLn7
	 zhW8lbVM+M8qkb/CH2APACijIxn4W98otQEcETuOp4kcFnDFbTXCY1gJo9QQNCyRAhy+p
	 O3Bul8g+PIDLc665duUPuS2N992HNYzj9v8x4FxiRljghiLbfr8WPFXq1mdIKkM5OmuxQ
	 iU90AKF+/lbi1+XGxNCwBCNTAUmw4uVLj2sYAIedHCSHBxreKlpVhMDUG/1ZUXTc1Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=T6ods5eLauWkWteLRzoYdA1Ogh3JhxqDtLFiQVVfs3o=;
	b=s/qHGaXZGoylZ4rlUaQQF2PlMPrZiwRTjkZX6IbvKckl2BSO5160Yolwij3Namzn9vNp
	 lcCEreW/0psaVrskSzCqaHQcpV1QfC/YMWqmbgbCpsSsKGKcUFaIms1Rw317bnsIXLGjT
	 LDJbCUQPG++uTC3MGwI3XFEmZQ0i0DSnjM4A8HbcY+CknMtgxBP70NcB021BVwoqlZ40U
	 bg6K37VppIHDCeHAai+T7X0XI85YtJ3QxRt2uY5mUD/3xTydxdZE6rfBQj5HKvj3BYT+4
	 xIlsKFKDOFn3yWGcOTZ8aUoNDFjlW7ynk6ldWZVUq07dZaycuhJYuiqhYYGh5pNfCog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=TXfz5Gep;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74475606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74475606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=TXfz5Gep
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385c497bf94so3761439eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796879449; x=1797484249; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T6ods5eLauWkWteLRzoYdA1Ogh3JhxqDtLFiQVVfs3o=;
        b=TXfz5Gep6rksuqBWs5ozdcprp+yohI6nanwEBWTsHPPg3ETIKVzEIvyLJ17lWAQ2V9
         KRxjaiph9EkAJSFABX6yV09H2k7XcQ5mz4jY0HJNMY5Fi7zBkNBPilKNqZjeuYo8DLp+
         IupOoQIgJ8XJ7Dbw9J00pq+ygGr9WmimAJOBAzwajcBsx4v0uc8Oqy+fXbleEXkdWmy0
         DET8nGGZwXWSP/d7iLGSeyPsWQ1zysmFigVJEu0/KMhrkRQYJxsugW6DtMy2BcVzlHl1
         ijFeknPXTsYjRJid70iyQIuig3Td6bRQlplBtStplvlJqoXDS/52wnzzHK1xzifd4Npz
         WlRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796879449; x=1797484249;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T6ods5eLauWkWteLRzoYdA1Ogh3JhxqDtLFiQVVfs3o=;
        b=Rr4XrHr84hry+JC10/XqY3YpS34KGfGjtOYdaZwGT7+RIZDvH5tnutCaBfFXMZnwi8
         52cLwdcEowXru7yYS8fhSx9gmtbTcNYCNbo2YD1NkH3dmX+TDzDfWASGScyPWTyJg+nZ
         kK1DE+tr7Wrcg0Rvxpxt//cvD7Ba//6am2mWi1xiouzvofavL0BIf/456fXeKYbQl8GD
         UQ+qHm28RTf6yrtWmaw6Gurf9XpQw/1CwMXDKOVUeJcWDxmDP9NP0xQxLIJP/oxiWF2k
         /MTfyfazrVVJQ4dvXMljneYzrsdmH+eYaLjvEbxbQPldWKHqJNIZdiGVvNxy3cV7F4dk
         Kd1Q==
X-Forwarded-Encrypted: i=1; AL+hErEzPk1R53+l3rtFjmXdFPN2DVsNyEPTQboOvGh0udTH9yWiV785Olefajh/71/Anz+yNrE4LZLSX3WsFmE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIIRBI31rGXoYile0HgdQ48zOM3s59S8L4WDZ0QUavPRNxb+bn
	p/afLLnCjQbfoUGpnJr36gdxgGqWde64wLbScWzLTYW5UnFt1MIISX/d6zYr9s8UkMrtRRqmma4
	9SMo=
X-Gm-Gg: AZFdTZeYN4W9OibDRtP8lvDPYqH7cMlo0caNrlMJd+lQuYedsFmRJltu72haHkIPTy0
	+EWZSnPIjwWI2AWdkUXNy809XlRAE6cRLoxqBuf4spKSLCfFNci3608RfKRpqVNKJG9JSFKu4o3
	ARykfjgvl+JPyzHIoAQGvag1TitWiaZJESxi0sjaricJKPdQwu36AQ1eESk4aj86Tpimc6bcWSn
	Sxtg86VUS04oRbSYODUs4pNE9iebgkADz7Cgh8gkLRCumtTJcj3cKTRINspK9Qk777fsLjBREfF
	hvmLn9ePm4u4ER7MW7WrejDKzMk+rKFQEid2/qrQvCH4GS6lRp/fI2w30EiCtnttw+dC83iUQ0e
	V00IhUQP8ey/qIUV3aBfCD06haAwTD4fVu861ZpmVVIxKkoGtEdQKzPD0RQEUJbVNIvOG+ewfaU
	DFMSomPMDwRWAsSZ9KPaE3F2Szm3X6Dqwt6iG3GYTp/U3m1cxWlhL0rHhZ/AnCGQu8ZkUjOm9Qc
	BEejUfaGLsVvT7zoK2S6XxJ4YPSLWSnyp+5L9OsK9eu+WrPxkCag6/B6lCzOpUVf4uSLr6VDCfv
	JBAkLnunPLNYt7xuPKPXg1dnGdQe29NHmuyYMW8=
X-Received: by 2002:a05:693c:4144:20b0:386:8d2:929b with SMTP id 5a478bee46e88-389bc541640mr5066088eec.23.1796879449364;
        Wed, 09 Dec 2026 21:10:49 -0800 (PST)
Received: from [192.168.29.131] ([2405:201:4019:32fc:2fd:478e:999:d6fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm30796338eec.3.2026.12.09.21.10.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:10:48 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Date: Thu, 10 Dec 2026 10:40:11 +0530
Subject: [PATCH v3] ACPI: power: Serialize power resource _ON and _OFF
 methods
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
Message-Id: <20261210-ssd-fix-v3-1-3cf8d2ec9ff8@beagleboard.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XMTQrDIBBA4avIrGPJaGpqVr1H6ULjmAglFi2SE
 nL3kkB/oNsH71sgUwqUoWMLJCohhzhBx2TFoB/NNBAPDjoGohYKUQies+M+zFzZ1lgldauVg4r
 BPZEP8y5drhWDMeRHTM8dLrjVt9F8jIIcOdGJfCNR1xbPlsxwIxtNcoeYBtikIn5v9b0FRy5Fr
 9GroxQk/+91XV8YB9zK4gAAAA==
X-Change-ID: 20261122-ssd-fix-6b7ab639796d
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>
Cc: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ayush Singh <ayush@beagleboard.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6016; i=ayush@beagleboard.org;
 h=from:subject:message-id; bh=8Wrr76+IZjTqfNqZl3E8yMxB2mBBu7E1kLSGkdxBnVU=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrGjRWxfNN0Tzx3w0/zudoXkUDUz5BuYfOpfxa0
 uqoro006P2JAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxo0VgAKCRAFzvXHieVa
 dL7rD/9fC2kMBNCFkMjEkfHuZL4cDQ6P3E6U5chDuZcvO67fzmIZqH814tppYlVBcBQUGLQjNkt
 GcaA9xEULpj1ysVZ4/YS9Ed6zSJ8TdMg9U15GXbd88ju4lXx01vIA25O3wIzFfCBUeoQgVD+FEP
 YtNMNNRsZiVm4ka+FikttQnjFr4XvbMztBvDy3BIuOVDhh/XpQMwGEsg0/iQhDtHeEa/Tdq+HD7
 vXDpP2LdNcd94m6pc1RCFUS47TjPOxoICWb6VZ4bKMKnhRcLIy6lBaWsK0PZa4zA2pH0r6k7Iqc
 i/l74nlLRdv4Rf92qv2UnmerL6M3M22ms2hKmJgyNFAwiytgA6sfZQ6qCQ+5wE6l/fYQqQMr2TY
 dLJC7YdlfRwws0P0JmQmiVNiKjAzUxAukVXvuOvHw4gyLJdntHjvkt9NX13vnrJH4PTSchxP3Cy
 eGw3sRppH8USgroQ4N/qhLv7F/hmSWsxS8f6YzugZmxwQ900R9QBSuxqf7wVI0MyNCdGPFVziwi
 bpqOWHf2s7GWeN84Hj7+3VRjgRwA1jR/rTa0g/cDiwuz+vm43n0cHOZ5ovGcFBtTwYfBNsTjUEl
 Qhp7ySVhS/khhhb2yPw8UPQ+FgIxJ3OpFz3a9q11FHiDPVjzAQyAMESyjTEaZMtqNbnuKDISvZW
 6X7oU98timei3Uw==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

On the Lenovo Yoga Pro 7 14AKP10 (83KG, AMD Krackan), the NVMe drive in
the second M.2 slot is frequently lost after resuming from s2idle:

  pcieport 0000:00:02.1: broken device, retraining non-functional downstream link at 2.5GT/s
  pcieport 0000:00:02.1: retraining failed
  pcieport 0000:00:02.1: Data Link Layer Link Active not set in 100 msec
  nvme nvme1: Disabling device after reset failure: -19

The _ON methods of the two M.2 slots' power resources update a clock
control register shared by both slots without any locking, and sleep in
the middle of the update. Since the root ports are resumed
asynchronously, the two methods can run concurrently, and one of them
can undo the other's change, leaving that slot's reference clock
disabled. Its link then never trains.

The same symptom has been reported on the closely related IdeaPad Pro 5
14AKP10 (83JL) [0], which likely has the same problem and should be
fixed by this as well.

Evaluate power resource _ON and _OFF methods under a dedicated mutex,
so that they cannot interleave with each other. A separate lock is used
rather than acpi_evaluate_object_exclusive(), because the latter is
shared with unrelated methods and held across OperationRegion handlers,
which may runtime-resume devices and so evaluate _ON themselves.

With this, 20/20 s2idle cycles succeeded, versus failure within 1-2
cycles before.

[0]: https://ratatoskr.run/linux-pci/2026/04/6586201/t

Suggested-by: Rafael J. Wysocki <rafael@kernel.org>
Assisted-by: claude-opus-5-5
Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
On the Lenovo Yoga Pro 7 14AKP10 (83KG, AMD Krackan, BIOS QFCN29WW),
the NVMe drive behind root port 00:02.1 (ACPI GPP3) is lost on nearly
every s2idle resume, while the drive in the other M.2 slot (GP10) always
comes back. Updating to the latest BIOS did not help, and neither did
disabling SSD power management via kernel parameters or recovering the
device from userspace.

The "broken device, retraining non-functional downstream link at
2.5GT/s" / "retraining failed" messages come from the Target Speed quirk
reacting to a link that cannot train at all. The actual cause is a race
between the two slots' power resource _ON methods in firmware, which
can leave one slot's reference clock disabled, as described in the
patch. I can share the relevant AML and debug logs if useful.

Testing: 20/20 s2idle cycles with real S0i3 residency, versus failure
within 1-2 cycles without the patch. Earlier versions of this fix were
also used normally for a few days.

The IdeaPad Pro 5 14AKP10 (83JL) appears to have the same problem on
the same root port [0].

As suggested, v3 serializes both _ON and _OFF with a dedicated mutex in
drivers/acpi/power.c, unconditionally. Since the lock is only shared by
power resource methods, the deadlocks through battery/thermal methods and
I2C bus locks pointed out for v2 no longer apply. The lock is still not
recursive, so firmware whose _ON or _OFF accesses an OperationRegion that
requires turning on another power resource would deadlock. I am not aware
of any such firmware, but if that is a concern this can be limited to the
affected machines with a DMI quirk again.

[0]: https://ratatoskr.run/linux-pci/2026/04/6586201/t
---
Changes in v3:
- Use a dedicated mutex around both _ON and _OFF instead of
  acpi_evaluate_object_exclusive(), which could deadlock through
  OperationRegion handlers and left _OFF unserialized (Sashiko review)
- Link to v2: https://lore.kernel.org/r/20261126-ssd-fix-v2-1-32c91f6532e3@beagleboard.org

Changes in v2:
- Switch to using acpi_evaluate_object_exclusive() unconditionally
- Link to v1: https://lore.kernel.org/r/20261124-ssd-fix-v1-1-ee8ef43190b1@beagleboard.org
---
 drivers/acpi/power.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
index 23a4e207a01e..ee6bed1a9bed 100644
--- a/drivers/acpi/power.c
+++ b/drivers/acpi/power.c
@@ -68,6 +68,13 @@ static bool unused_power_resources_quirk;
 static LIST_HEAD(acpi_power_resource_list);
 static DEFINE_MUTEX(power_resource_list_lock);
 
+/*
+ * Power resource _ON/_OFF methods may update hardware registers shared with
+ * other power resources without any locking in AML, and sleep in the middle
+ * of the update, so do not let them interleave with each other.
+ */
+static DEFINE_MUTEX(power_method_lock);
+
 /* --------------------------------------------------------------------------
                              Power Resource Management
    -------------------------------------------------------------------------- */
@@ -362,13 +369,20 @@ void acpi_device_power_remove_dependent(struct acpi_device *adev,
 		acpi_power_resource_remove_dependent(entry->resource, dev);
 }
 
+static acpi_status acpi_power_evaluate(acpi_handle handle, char *method)
+{
+	guard(mutex)(&power_method_lock);
+
+	return acpi_evaluate_object(handle, method, NULL, NULL);
+}
+
 static int __acpi_power_on(struct acpi_power_resource *resource)
 {
 	acpi_handle handle = resource->device.handle;
 	struct acpi_power_dependent_device *dep;
 	acpi_status status = AE_OK;
 
-	status = acpi_evaluate_object(handle, "_ON", NULL, NULL);
+	status = acpi_power_evaluate(handle, "_ON");
 	if (ACPI_FAILURE(status)) {
 		resource->state = ACPI_POWER_RESOURCE_STATE_UNKNOWN;
 		return -ENODEV;
@@ -426,7 +440,7 @@ static int __acpi_power_off(struct acpi_power_resource *resource)
 	acpi_handle handle = resource->device.handle;
 	acpi_status status;
 
-	status = acpi_evaluate_object(handle, "_OFF", NULL, NULL);
+	status = acpi_power_evaluate(handle, "_OFF");
 	if (ACPI_FAILURE(status)) {
 		resource->state = ACPI_POWER_RESOURCE_STATE_UNKNOWN;
 		return -ENODEV;

---
base-commit: 988117cc1bb17338c586a4e21ade88b5397eac33
change-id: 20261122-ssd-fix-6b7ab639796d

Best regards,
-- 
Ayush Singh <ayush@beagleboard.org>

