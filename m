Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157562;
	b=Wpo9REt3B5gWv+Le+QhHhvXiCXlVfuabkcQjt5/WYZR6aifqDouk337smm72EmhBr1xQ
	 fw5TrQkFFdcu+Z7TNTFWlruGwwtWnh3Tj6qhU7tRreFl4PNoRP3KcagHnxMErrIWLI6F+
	 G7JksrqZoUF++CZrzzuERUs+y9tkUIjyaW7QTE1AW7Qpr5HuutzIKdQSkB6W97aGdv2Cv
	 rM2MmhGIE2ovgRLLH5+FjC3FIi26n3da40e47v/GnjIvERmhoerSd4J8VEnFkD2kp/XPZ
	 T472a0pkPX2v6bmYZ7V6kYkuJ3u+B77vU03anjWB+lkAsmsy5Yj1YLBjTQGENn/G8nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HDyV67MFIxQ+TM/GxgPL4BXg+XYDTFGotgofKXRw9Tw=;
	b=camx9H4dUmIS+XB++V1xbMEyYTR1j4NWHwwnZ4XOTuXwSNT1J3Ynh42VzlP5KGJ4vxxV
	 ARmlNRhHrcNrER1HsDrmDkhd9IeApsANnG5iH+JivW0q2eZtBLajXGuOwVnhuR7jwMnu3
	 zAlMXfpcce6oHqlj2Y80wFqmKEI0DVflBSdUn5WUTXRN4uWvEY71wOxjtn3EIeXGBS/zd
	 c94WPK8CAY4N5Hqc0Ew1YEx+759Hs/T/EQJ+UDq54A6UyQYInQqMwklQYcNBBv1dg3Jsa
	 zeWcygKNKkozhQx+p2un2Psn7MS+MY4+NYxJF8DZ9jLy3DbDEcUkdxqILCJAONBkayg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SxOGGSpI;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F469606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F469606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SxOGGSpI
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1647987b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798157560; x=1798762360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HDyV67MFIxQ+TM/GxgPL4BXg+XYDTFGotgofKXRw9Tw=;
        b=SxOGGSpIPmyISI9McyWfszeIfghZyFcoaL0R0osRVgP3gHxe88qVgoApyU5oEOlibc
         Xq5jsGn/QGo68LB82yM3k7E+Wd27QK+aKIipJjBEwlz6XmNIH71rGHmGov3Cg19zM13R
         HmppLbMaWLFns/gQV6AmKSoM72bi1d5LW7nYsgBe7KHFviGNJXv42QmG+f9D3mXTYEzJ
         6X5XLCbanUJAsdkko8FcSfTV/QvkS86LP8vB/r4FBKtH09p2BC8ULnkdrzpN50rW1DdN
         lydO4qp/vrsMvx7x8QLN3jr4K95Ai7He/6b+WfIzEohrYeKv/cnjBE1DNQJLvkfNaKBE
         9N/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798157560; x=1798762360;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HDyV67MFIxQ+TM/GxgPL4BXg+XYDTFGotgofKXRw9Tw=;
        b=OKw7FR2nZwlAVThmzI1x2VMJWHSU4G6ENtseaQ6HDwk7zcH2wWRXBkF38+x0wq84qg
         bV70nqRFaLQxRAXviqqrXkAZeeuymdnVK4e4ONtOmykB/GPxkvM/lqlvV7LbTPTXHPsF
         EKLNdHNnyex3WmwyusDdKYxp/tZavIL/5F7NSDmrmhJD1HjZHO3k8Pu7UUcNTM4AxCbi
         KEQJI+l6xbAmyh4aNQbdTC3ZHtTYk2F0vfJefBWKsBpTmPqgjzFTHbg8wKKjnlb0WWgZ
         vwDN5GsJ1bxEu7V8PjPfmZO0OZFvyPk1B8BidTFNblsooS+1aLJylESMjF4+4eGMCn9W
         v3nQ==
X-Forwarded-Encrypted: i=1; AL+hErEnKTytYUyJq2jeozolM1aBzbkz2biHPm+XKFL3Wq8rskTNNjtNhnJRPbMndcn1Ej4DzYq2KbqJFHbL8qs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgz1c2e6RIHqUG+4McLaDGWeXcbfeUhgCk6SVCISluDD2qNI7J
	spDKweiImqAiLtJ7OyEw+CvW5T06+Jmuw4P13mHwUOZOdgE3DMppP9q5H3RUOP1Vqxs=
X-Gm-Gg: AZFdTZdl3gWJRMJ3Nhs1mJxpOehj6CyLUHifucOAuM2E+nhnJPxrsvbwAJxaKsjO/Q7
	YbLSXCm0gDGyxdyCC6qckfhgbqMxyoi+NnkWFJ1p4KHkQktSQ2IlK1I1N3uTvUYKS7+so23aN8S
	GSt/Z+R1xy4UulIs8PeBG33ZTkGVc/SYsoLXO0kP0UagoZqsDAShrbR8+I+Xua6JezJXrPPbtdT
	cyCkqyzhL7EefYjx3rrZUJ8+BKogG53WEAHJCAfEJXFKxCGqILhO4wnp5Ib5gqa4WkJ4Bsl4S4t
	CX2haRRsroqqFUnlZaM3lJRa2VzSIO5s6iFKw3XDayCLUVUYmtyPHjObBNQoNjFM6BiDeCkPzAs
	KHb2dI4MWjyOJ1fWopC7VK1/iddDdFX2/7mAlt+kQYitH1P+GYllUJyZI6N6hkkBuFFznP39ask
	t8meTlVaCTj2s3iO9nWv1kpYz2YIAW9YYPgvn9N2w+YuQPYj7xcx36Li9JND/l+sgtqWl+vzIoG
	kGgCODg62vTr/j3qqvr6zessEI54aILKrDbCdX34TwmG/MROc/d/L4a5PfD7Vuw8q3AQOLqViG1
	xEmwXZ2G7/lWrSfrrS55O6Pt5U+cZlYq8UHZ3hoxSIjC3qqBLIHVJsTnlEjQWHuYI4l0lLUoLaX
	geX6mZrkVdJqqyBI8t67YOtk/K8apzjZOBSl1Xs00KzGIssGiEbdy9tuPaqx/C9UJ
X-Received: by 2002:a05:6a00:b603:b0:8f2:283b:4e80 with SMTP id d2e1a72fcca58-8f26fc1f6a9mr6453328b3a.22.1798157560160;
        Thu, 24 Dec 2026 16:12:40 -0800 (PST)
Received: from power9.lan (2403-4800-34cf-9200-7dc7-75cc-6ab7-4d81.sta.dodo.net.au. [2403:4800:34cf:9200:7dc7:75cc:6ab7:4d81])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3d8sm13360431b3a.14.2026.12.24.16.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 16:12:39 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-pm@vger.kernel.org
Cc: Samuel Zhang <guoqing.zhang@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	amd-gfx@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [RFC PATCH] PM: hibernate: Resume devices when the image cannot be saved
Date: Fri, 25 Dec 2026 11:12:29 +1100
Message-ID: <20261225001229.42119-1-8@tle.id.au>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the hibernation image has been created, devices are thawed so the
image can be written. Since commit 530694f54dd5 ("drm/amdgpu: do not
resume device in thaw for normal hibernation") amdgpu leaves its device
suspended in ->thaw() in that case, as it is not needed for writing the
image, using pm_hibernate_is_recovering() from commit c2aaddbd2ded ("PM:
hibernate: add new api pm_hibernate_is_recovering()") to tell it from
an error.

If swsusp_write() then fails, hibernate() frees the image, thaws tasks
and returns without calling into drivers again. The device stays
suspended while user space carries on using it.

On a POWER9 PowerNV machine with a Radeon RX 6600 XT and a GNOME session
running, an image that did not fit in swap gave:

  PM: Image saving failed: -28
  [...]
  amdgpu: Move buffer fallback to memcpy unavailable
  [...]
  EEH: Frozen PHB#0-PE#0 detected
  [...]
  amdgpu 0000:03:00.0: ring sdma1 timeout, signaled seq=3896, emitted seq=3898
  amdgpu 0000:03:00.0: Starting sdma1 ring reset

and the device did not come back.

When the image cannot be saved, run the ->poweroff() callbacks followed
by the ->restore() callbacks before tasks are thawed, like
hibernation_platform_enter() does when it fails. amdgpu skips
->poweroff() for a device it left suspended and resumes it in
->restore(). Wakeup event checking is switched off and recorded wakeups
are cleared first, so that an event from the failed transition does not
abort the pass.

This is not free, and it is a sequence drivers have not seen before on
this path:

 - Every device goes through ->poweroff() and ->restore(). On the test
   machine USB devices are reset, the NVMe controller is shut down and
   reset, and the network link, which went down at freeze, comes back
   about four seconds later than it did before.
 - In shutdown mode ->poweroff() was not called at all after a failed
   write.
 - The pass runs after platform_end() and without the ->begin(),
   ->recover() and ->end() platform calls that
   hibernation_platform_enter() makes around the same callbacks.
 - A wakeup event that arrives during the pass (the power button, for
   one) still aborts it. Devices whose ->poweroff() callback has not
   run by then are not restored. The same holds if another device's
   callback fails first.

Resuming the device from the driver's PM_POST_HIBERNATION notifier was
tried first. It is too late: tasks are already running, and with a
compositor the device failed again about two seconds after the resume.

Not changed here, although they can leave a device in the same state:

 - user space hibernation: snapshot_release() and the SNAPSHOT_UNFREEZE,
   SNAPSHOT_FREE and SNAPSHOT_POWER_OFF ioctls;
 - hibernate_quiet_exec() (used by nvdimm);
 - test_resume mode when the image cannot be checked or read back;
 - power_down() when hibernation_platform_enter() is aborted before the
   device's ->poweroff() callback has run.

Tested on a Raptor Blackbird (POWER9, PowerNV) with v7.4 plus
work-in-progress PowerNV hibernation patches and two amdgpu patches that
reset the GPU at freeze, and in QEMU powernv9. In both, the swap of the
resume device is switched off before hibernating, so swsusp_write()
fails with "Cannot find swap device" before any I/O; the -ENOSPC failure
above was not repeated. No test had a wakeup event pending or arriving.

On the Blackbird, with a GNOME session on the Radeon, the devices are
resumed and tasks are thawed 3.7 s after the failure. The session was
still usable afterwards, and in the following 30 s the kernel logged
only the network link coming up. Its windows had moved to another
monitor. In QEMU the ->poweroff() and ->restore() callbacks of an NVMe
device run and the device works afterwards. Not tested: any machine
with ACPI.

Signed-off-by: Trung Lê <8@tle.id.au>
---

Notes:
    This is an RFC: I am asking where the fix belongs as much as proposing
    one.
    
    include/linux/pm.h (v7.4) says of ->thaw():
    
      "Undo the changes made by the preceding @freeze(), so the device can
       be operated in the same way as immediately before the call to
       @freeze()."
    
    530694f54dd5 skips the resume in amdgpu's ->thaw() once an image has
    been created, which saves a lot of time on machines with much VRAM.
    That leaves a gap when the image is then not saved, because nothing
    calls the driver again. I can see these ways to close it:
    
    1. In the core, as in this patch. It covers any driver that uses
       pm_hibernate_is_recovering() the same way (amdgpu is the only caller
       in v7.4). The costs and the cases it does not cover are listed in
       the changelog. I am unsure whether the pass should be wrapped in the
       platform ->begin()/->end() calls as in hibernation_platform_enter();
       I have no ACPI machine to try it on.
    
    2. In amdgpu, by resuming the device when the hibernation is abandoned.
       I tried this from the PM_POST_HIBERNATION notifier. It worked from a
       text console but not with a compositor running, because tasks are
       thawed before the notifier is called. I have not found an earlier
       place a driver can hook.
    
    3. A new notifier event or callback issued before thaw_processes() when
       the image is not going to be used, so that only drivers that skipped
       the resume do any work. That would avoid the cost of 1 and could
       cover the other exits too.
    
    If 2 or 3 is preferred I am happy to drop this patch and to test
    whatever replaces it. The amdgpu maintainers and the author and
    reviewers of 530694f54dd5 are in Cc for that reason.
    
    There is no Fixes: tag on purpose. The gap dates from 530694f54dd5, but
    this changes what every machine does after a failed image write and I
    do not think it is stable material as it stands.
    
    About the testing:
    
    - The test machine has no ACPI, and amdgpu needed two further fixes
      there before it survived a freeze at all. I will send those to
      amd-gfx separately; they do not touch this code. A test on an x86
      machine with a discrete Radeon (hibernate with too little swap, or
      with swap switched off) would be very welcome.
    - The QEMU runs (TCG) print "hard LOCKUP" reports from the powerpc
      watchdog, one of them 14 ms after this code starts. The same reports
      appear without the patch, during boot and during image creation, and
      none appear on the real machine, so I have treated them as an
      emulation artefact and not looked further.

 kernel/power/hibernate.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/kernel/power/hibernate.c b/kernel/power/hibernate.c
index e365e440cd52..c8dcd25791a1 100644
--- a/kernel/power/hibernate.c
+++ b/kernel/power/hibernate.c
@@ -762,6 +762,37 @@ static int load_image_and_restore(void)
 #define COMPRESSION_ALGO_LZO "lzo"
 #define COMPRESSION_ALGO_LZ4 "lz4"
 
+/**
+ * hibernation_recover_devices - Resume devices after a failed image save.
+ *
+ * Once the image has been created, a driver may leave its device quiescent in
+ * ->thaw() if the device is not needed for saving the image, on the assumption
+ * that the system is about to power off.  If the image cannot be saved after
+ * all, run the ->poweroff() callbacks followed by the ->restore() callbacks,
+ * like hibernation_platform_enter() does when it fails, so that such a device
+ * is resumed before tasks are thawed.
+ *
+ * A device is only restored if its ->poweroff() callback has run, so this does
+ * not help if that pass is aborted by another device.
+ */
+static void hibernation_recover_devices(void)
+{
+	int error;
+
+	pr_info("Image not saved, resuming devices\n");
+
+	/* Do not let a wakeup event recorded earlier abort the pass. */
+	events_check_enabled = false;
+	pm_wakeup_clear(0);
+
+	console_suspend_all();
+	error = dpm_suspend_start(PMSG_HIBERNATE);
+	if (error)
+		pr_err("Some devices may not have been resumed: %d\n", error);
+	dpm_resume_end(PMSG_RESTORE);
+	console_resume_all();
+}
+
 /**
  * hibernate - Carry out system hibernation, including saving the image.
  */
@@ -851,6 +882,8 @@ int hibernate(void)
 				snapshot_test = true;
 			else
 				power_down();
+		} else {
+			hibernation_recover_devices();
 		}
 		in_suspend = 0;
 		pm_restore_gfp_mask();

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1

