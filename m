Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882565;
	b=MqRgVwQSEfu6nBXgd0TptSFSIS4U0F5hZrXKVBe+cJVihgdL+R7B9f8gGvAAJBK4b3rB
	 7fxqlqMBiQFcPuqUIkyS1CuHCzruAlfz3t/eqBgPbRU3JY3M7uqYeu/AtY8cBhKhHwt2D
	 uCUNZ7C6QL1b65+1Oh5V6vG00xv/ypeRQ7ett/3UM83/sKE9H50BWXHbJTsTRmeRB6yqg
	 gjx4iKcRdkrsHcndnSyG13RR4ivUbWXE5nKN+OZWZR0wVnUmcoxLLk+guaBvO9+1D/I1a
	 ecYaVPcff8R6GnW4IDu4wicUoWKdTT1xZ7gbqYXTMNgZB1b9PDUUWnqFRPSs44zWKzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DwIaKdvvLgZE3L7uja4/JQ5KTDYM0kHwkeLRQCT8KB4=;
	b=YWql0ePeyfh/H2QCppoO+/adv4BNQPuMweFeHW50yFiWrD5wqNmo4T/1HaXzC/hZlhAh
	 2q/im6dafHGtz18rfcfmRyq/k7AfLKmEwZ19dydyZsTs5A9UEOk9vs1oYSF9R62H6vEgB
	 GVV+OhYKhI09g7gEko/vPjBWFr+KB0qi7I+sUQLU7xT+ZDkal+QGCqM0MSG0cimCLhm5Q
	 zyJSBtsSsM7y460yAaRUa+gDDC/LYG+jXbQRYB7ki0RvOrgCjHhQW6m9WkcVWGDfLkHua
	 XEzj9bVqSQXv1lRPDuLJuqqMzDl//+gkeTvYFp1neSChnOwHn53jY0nFUzWhEpr4yJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xcqDlOE/";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E02A606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 09:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E02A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xcqDlOE/
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so10912360eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 01:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798882564; x=1799487364; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DwIaKdvvLgZE3L7uja4/JQ5KTDYM0kHwkeLRQCT8KB4=;
        b=xcqDlOE/gv3FLzfLK2BH0cYi0SKYdn7raanrHJlTUr/57CLJ+gHCRBVYHRQsdDSbWB
         rnZQHqcI+6XN90ePerC4avpphT2xxK2Pb9wmvtFFKZ2x28EOhOzXOZROczjtGJawwgHg
         9DjoE5GtH3jRk2+gHFTxCV0/xnXuYupRSSfdn8doDVku1772UhmWzuPNI1ZQJklthMNr
         u3AqMWk117HJqRFT07RaUWl82raYXDW9sd8bQvFcTD6skSt+s9j/dBwO8IFVS1/wTC1z
         jXxZ16jBqxknrFEKOzNeqcqHnNXvcnN0gtnTrtfFuqhnpXT27nfhfNGguhNQkd9XLaHP
         W/ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798882564; x=1799487364;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DwIaKdvvLgZE3L7uja4/JQ5KTDYM0kHwkeLRQCT8KB4=;
        b=2j3sjVO81jN0QWilkTMU5VrSqTuZQbGHyHvYxEL8/jStP8bS23AROjbIFnkprTQpcb
         2UVGJ5UNNC86RptNdEBZnRRje0r+XUJS4nqj+R+yGMucOwHZQqM8HBj5/qL2IGCA4ekl
         DbAAng3KCVmlnlSDvzT1hxryu9oBTov3+vuDC7nAjDsnosPdMpzJbfGGUJV0CQS++6It
         225RRmdzO6BPHO3/xRjm+RnIf7ns2E15uuRiqJcMqsBG7IqOfHpeviBz0WE7llOHMdZs
         S0JOgrTeWXZlsxFI5fCkWnuSffJ26m+ya6CL1dgY9/pc6b1Q99jb3BJOJ+tFlRv+a3vW
         gyzg==
X-Forwarded-Encrypted: i=1; AL+hErF6F1uqBwOHlwXloEFmtfhIIDcpsaArHju15IGIMZFR1onnGgjjd22fMeiSGefNLK4/QvIRIHQwvHJ4xz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQHRolCVqv8yoeyiI71PNXlwTLXxMbPcWMFutnrQqoxavFH/vh
	wO2E8AK5t111QNAFhsIG2RqLbS2aJ6biuvndxHgohevpnTrIxLm8+bZv9FBckCr4zOM=
X-Gm-Gg: AZFdTZehz9WW9B7MwXISDkw8kECCJofvf6AXwxukKD/gqCeW7pYzkKA2GfThCPH7xnC
	CdJ+6HSpUCouVHg0mNeNRpT7Ny0aCZBkQVbXKQIzzQ+VY1POksa7m/yK6YQ7ohWcQ1ycrrr5g3U
	psUJye87QC+i5ERjhurmskSpuMbSj+hHq229eWKYFgtyVBOpCpACPzMo5Px+YDbrU4CuG1PHugk
	LEemvf0Yc83Nai11qgdbDZPRgmKZEQiz820c/t0IHdTJa8P9pqe9ZqL5nUCQQ1/nTCrt14VLFj1
	rmHo2f1KBtUOffrtwixI5ixcOaM28m2tba0Nx+ebLTqdSIPtvJAejBNgEIzwwAEovhwHvwt5M+j
	z0FFxCt4zNP8S3XH/OfJO10dbb9msTofh+9oEcid4dgQUNgGAxBWy0ksgJOdKLLGSe7+gwbi8LN
	dGPgr29ZkooRMYp9EYOytTmt01ntlr9mpLeM66XL+9LHeyJaOolmax+mGqR+/qPJAvG3QdrBc7V
	2/KT0HG5iRBTo3WT18k1N4Qt8S3mrVBAD3KKeWenNCaYxstxCG/wNG9FziZsg7ZB3ju7nDQ61Nk
	Soyza6rfB+X9qmusw5nH0IaLgunjgk0Sn/pe3adeqd5X1OThQJ76UIJ7weo=
X-Received: by 2002:a05:7300:434b:b0:38a:d694:e9b1 with SMTP id 5a478bee46e88-38b27905224mr47602978eec.18.1798882564158;
        Sat, 02 Jan 2027 01:36:04 -0800 (PST)
Received: from [192.168.1.199] ([167.179.65.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm122932105c88.1.2027.01.02.01.36.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:36:03 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>,
 linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH v2] md/raid1: return early in raid1_reshape() when delta_disks is zero
Date: Sat, 02 Jan 2027 09:35:51 -0000
Message-ID: <179888255117.40900.17257922081288352083@gmail.com>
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
without suspending the array or skipping unchanged values, unlike
raid_disks_store() and update_array_info().  In raid1_reshape(),
attempts to change chunk_size, layout, or level are rejected with
-EINVAL, but writing the existing value passes that check with
mddev->delta_disks == 0 and still runs the full reshape.

Because get_unqueued_pending() subtracts conf->nr_queued[] from
conf->nr_pending[], freeze_array(conf, 0) can return while raid1d() is
still processing queued sync or error r1bios from retry_list or
bio_end_io_list.  Freeing conf->mirrors and replacing r1bio_pool during
such a no-op reshape triggers a slab-use-after-free in raid1d().

Return 0 early in raid1_reshape() when mddev->delta_disks is zero,
since there is no mirror array resize to perform.  Actual disk-count
reshapes continue through update_raid_disks() with delta_disks != 0.

Fixes: 50ac168a6e0a ("md: merge reconfig and check_reshape methods.")
Reported-by: syzbot+cca8e7b69dbd337f4e89@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/16173f25-110d-4055-b76c-e8f00b9aef3c@mail.kernel.org/T/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
Changes in v2:
- Return 0 early in raid1_reshape() when mddev->delta_disks is zero
  instead of checking MD_RECOVERY_RUNNING / MD_RESYNCING_REMOTE,
  closing both the non-sync error r1bio UAF path and the md-cluster
  recv_daemon() TOCTOU race pointed out by Sashiko AI review.
- Remove the inaccurate reference to raid10_check_reshape() from the
  commit message.

AI assistance: Antigravity/Gemini assisted with reviewing the v1
Sashiko feedback, refining the v2 fix and changelog, and verifying
the patch before and after the change in QEMU x86_64 with the syzbot
C reproducer.

 drivers/md/raid1.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 894efb50c..20adf96ae 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -3313,6 +3313,9 @@ static int raid1_reshape(struct mddev *mddev)
 		return -EINVAL;
 	}
 
+	if (!mddev->delta_disks)
+		return 0;
+
 	if (!mddev_is_clustered(mddev))
 		md_allow_write(mddev);
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

