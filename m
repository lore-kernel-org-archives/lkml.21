Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880094;
	b=CFwdOph0y2zTIvlOCLnSlx/FUcqzgEzi2JlAb4ZhWSV5rhRMgIwyekfFajJZRTfUERKy
	 qDCUCGlBy0xiz4Sw2KMOLIT4D3ieoKP+RbTyVD7K1yC60ayEvdamw0TnIbsn0/n1GofGy
	 sm7CTB2xncBvE3jL5MvNwXSfshVawK31oTVXCm307G0J6etjyMTBNOwfM43Rms0s5llTM
	 aFUWybtwPe+Nej8Qt3ORjHMZ39RMXzgZMRsYjc9MfxJvZNIH0hb/UB3LvD33RPpuwGgq3
	 0vnssR/Y783+GlJdGyCTXkgJyZ1rT+zo8YtJ2FQiJLVW10aYOQo9VNmShTJJJ6GZ2CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=B83+mzg4LwJMYtIDyeTSYEkZFRewttNCKO8m7FpwhnU=;
	b=IVfZOSo1wljhil4lGysUZDHHPPiQ6sGLFUwBkqOs4sW3hH9mUCo+STWDacWox4zPLasU
	 BFneOSqg5YDP4mttaVuv49KEngbggIcybDd4yNdEP6FFj5XXH6shsH/wv1KatgySUImWs
	 OgVjzJBOQGzqUbVdC9kn3uBbk1jDYgwUlpIaqLOshLVB5HWrfX9x7oej4lnnyCtRitFHD
	 4FMJXUDxj7VZK223WmWH9aWVSmDRnfIjlLArsDDKC23dGmw35guskEfBLuqbhASIuxceo
	 JfRqvJFhg8m7ai62WPKcTMtAL5g1kHWCbrrvNrGjZedLYnlmozM146B/NkgcWEBvcMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qn2eUuAf;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2604C606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 08:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2604C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qn2eUuAf
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so510694eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 00:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798880093; x=1799484893; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B83+mzg4LwJMYtIDyeTSYEkZFRewttNCKO8m7FpwhnU=;
        b=Qn2eUuAfUP8rOeNvjUfQ5SWEBjGE5cnqXugzUYwZK56ivcL0Bdp+r5i1/S72jKUc4a
         W/3eda2AcV+A1vLlzrblTIclsZ86PtCpbQ1ZBw6/vxtXDuuPvbNyqyDn2pG9m2YfBapK
         9bGj8T8/IcN+6522FkjxdKV3k8yRJFhyOlr0ggBcYtpfcNcIziGtNgsN1fKSbhGt4mJN
         SrxxiaQNCNSCKF9nuGncLSRgB7rmcSlFHP4JgsXAlhEZmpfnFGj5GccehseuWfrautzh
         kXdUkDdHPIiH5E1iG0t/r6t4i+44/o1mUNv26sVy69hG5KnkSzaELAwjJxVx33amQjFV
         MIqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798880093; x=1799484893;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B83+mzg4LwJMYtIDyeTSYEkZFRewttNCKO8m7FpwhnU=;
        b=ZIiYMrhNB7/8g1i+yhPkCOpd3HA3iqyfgqmwdbuSt4hvrCPInMEPtfVGyuHnOo7Rwr
         aGaXfXZ7A9zVkDhGbFBTrfVnDD5akQ8XxUz6c4j/tKL5hoK1V/BXScxIwZdkEJvOmCU5
         2lP1iB4iDfbWndc8GsV1mhHSgT/CimbGVJoN62WcE0rzs+Cukmv9nvhTD/5BArvrkTG1
         gCx8hyj+gDDdGmYN4YMSNTmPQNWed4rk97nvLCsWwA77xbBS+WHpY13g9prf3aNc6e7C
         Zgc2LJX0l+AzJsH+h8OevuO5PN/i2i1Ruy/ZUaei6AwAAIeQ3yXssuyN81rHs8ncsa0n
         pzVA==
X-Forwarded-Encrypted: i=1; AL+hErFtw+munLH7lg08j9+/CsXdqYHngviNjBVIrR8APqUvoCP7kWMVx+XORrZOlKthxczikYJqLS6OwGef6jI=@vger.kernel.org
X-Gm-Message-State: AB4q+uERAlGFnPj7+UwSymQug9Hnzf8CV5jESnAdTtPiCuikZO5EBoo9
	DyC0MV4LdMDDNnLvVZ5Tr4HYCJAu5zi8xSVR1fOXN5aKRAYVgeU72myr
X-Gm-Gg: AZFdTZfBhf9YB0Wd7G11qKLW4WAmCQPKghNZlPAuHWgZGacfrRwA8bunsXIjtq6vQUy
	7Qy3o3bHz4CmfTEPMmnfQ3Qf7MKFCJJ3bPqVBfJZx7u2lzZcOm9NEitemsskN6nzYCSJxtTQncV
	1WOXcrClMNzGpA/skufGZPjDJq9mKAchI7vLISKwTo/tWnLLAhdcfPRO8stQIo0YnKGotFs6kSN
	3D1zuOY5wL7kOO0Oqhwb377LqAcF3ph4TSVSP9bdFZjBJczy7GZCYsrTL1SY9v4hV0/ZOcl5mzz
	H1hWqlHtyJzEgWTKw3F+q7jmn6gDtdEZj4MQZGD7KGKNkqLRk9coGPUy3WOzK7bQly7OEOzLZD7
	8RVv3Woy3IN53cnxnoUnJWrYpYMNs3dtwB0DWcx1KEEF1hFYzjapQw4pbttT5yn+AcKwU5pZANY
	yzBojBlAfZJ1vNAxNwSCu/lZjRMnLLviuDr1+MCNccCh4mS61xSBjKosPogeT8GSEsYH+hDFjES
	ljQ8HeQMX/0xEcCVI/i0iLDKaF9lIKij/dec+3kV5VFtfme7nnBQBu/uZs5y66RCLFu/zdLjwVp
	Y0y/PFfVEdoqmFHeWF43aBPiclTzHL/PKaet+C4Gthk2F2VcUuD7Xd7YBG4=
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr50215232eec.12.1798880093166;
        Sat, 02 Jan 2027 00:54:53 -0800 (PST)
Received: from [192.168.1.199] ([167.179.65.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm53716034eec.5.2027.01.02.00.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:54:52 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>,
 linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] md/raid1: reject reshape while recovery is running
Date: Sat, 02 Jan 2027 08:54:43 -0000
Message-ID: <179888008305.13276.1007385877179502969@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

layout_store() and chunk_size_store() invoke mddev->pers->check_reshape()
without checking whether a sync or recovery thread is active, unlike
update_raid_disks() and raid10_check_reshape().  In raid1_reshape(),
freeze_array() can return while raid1d is still processing queued sync
r1bios because reschedule_retry() increments conf->nr_queued for sync
bios, allowing raid1_reshape() to free conf->mirrors and r1bio_pool
concurrently with process_checks() and sync_request_write() in raid1d,
causing a slab-use-after-free.

Reject raid1_reshape() with -EBUSY when MD_RECOVERY_RUNNING or
MD_RESYNCING_REMOTE is set.  Since md_reap_sync_thread() runs under
mddev_lock() only after all sync r1bios complete via md_done_sync(),
this prevents freeing conf->mirrors while raid1d still uses it.

Fixes: 50ac168a6e0a ("md: merge reconfig and check_reshape methods.")
Reported-by: syzbot+cca8e7b69dbd337f4e89@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/16173f25-110d-4055-b76c-e8f00b9aef3c@mail.kernel.org/T/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the KASAN slab-use-after-free in QEMU x86_64 with the syzbot
C reproducer, writing the fix and changelog, and verifying the patch
before and after the change.

 drivers/md/raid1.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 894efb50c..a8c31c5ee 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -3313,6 +3313,10 @@ static int raid1_reshape(struct mddev *mddev)
 		return -EINVAL;
 	}
 
+	if (test_bit(MD_RECOVERY_RUNNING, &mddev->recovery) ||
+	    test_bit(MD_RESYNCING_REMOTE, &mddev->recovery))
+		return -EBUSY;
+
 	if (!mddev_is_clustered(mddev))
 		md_allow_write(mddev);
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

