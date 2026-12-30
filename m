Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620134;
	b=Ru0onRo+8n0X8BtyfGLjCQG6uhrRP59ywd8LtnrH9PSOIuMJ4FyTQM+bXj+kO1kZUIeN
	 L8oBgU9uSPB6sopfRKJJkcWBCFQ7XMtWuwI+wzMe5AXuaMvu02alArF3DOwVgpmGzGvHq
	 05EWQIJl8DP1D9AEQw03BboU2bhCO3dR1Q+vxbWAxR5MeP4Z24IYv3qkaamUbax4WpmeV
	 ZQw4TMMUFxOwYO5Djx/OkkGO0x5GdYRk6WbrKbTSdvzUCwX+7cXLabUona/VaegbLAWIU
	 m9wN9j5AJvVO+ZCF275HFajGbxyTGRt3zTnHmb65C6p33Wz1vqlRbt3xROTki+eI6/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cHchiUVbqxvRSbxwDTNUuP6OHnzWYnE5KSGJlMXOs9I=;
	b=HNFFm6r9OhnrlB8LRq7E1eAQKqyitpbMWxNw8uejcCWNQvLKrTbBqT+TppA1Jh7WknpD
	 5DjRjLt1zQvW4XWfUdaYpa5avzl7hUUcI1YpleIKZ8YdAhtaVWgkfq7nKxurcJxehIxqQ
	 xqvlMIYZ+FrVFxWGpef8A+xnZyYmzc5hcrAmOX49PkTTsAwQkW2Z2aepj8X9/wUFxubjA
	 B2cJIhgeMk8JF3WgcL5D+8G29X9cNCuoWx+nCze3x3mb9vPafbGHQZWJAjNbTGliV3Nnr
	 LVpXgwYta8uWSnebzS+ImEvuMDcXB5kWMvcDFxyqF3YmT3dnu/6AI0t29AlAjzLYj0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RUU27XL2;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D60606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D60606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RUU27XL2
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so8299300eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620134; x=1799224934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cHchiUVbqxvRSbxwDTNUuP6OHnzWYnE5KSGJlMXOs9I=;
        b=RUU27XL29n0fDGSxGFLNFhI3U0aGNOYymHUZ/p2WSvxesg9iQoqBkdQYeDocNTP/Ih
         qpMhX88Raid/X2Xent3MKO1PXeFrRlpROUkN2hS/TwNi64hcbFZ/L7xg6udW692JZcdQ
         VRJDt3BpHaTWhjxYk5bvxM6/xxBYNQOtXbHnF29nBYOJd/hY4KkQS0Db5DOM21jEB4Ki
         SGR8+H5ceu+F9e8xF5Z1fiCqbGYus7LFmk/hPdC8a6gLAlpvqepQC8pGA1SK+TyW1wGA
         nupU1NZ1fda+gJXpDV1PIzbcrcSuO4pRr3LgqDtG98wPY8mGy1Tesk1fgTrs8D4hqlTZ
         NtFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620134; x=1799224934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cHchiUVbqxvRSbxwDTNUuP6OHnzWYnE5KSGJlMXOs9I=;
        b=ZZOQuMTZBMnUbENXZJHnjbgcfUOFTMkCsSlwGPlRyjEfHIDFfaJHEwVJ315y3bHmUU
         a8m5DW1e8UoZcWYQnnsLOzi99eIxbT/r3yhbo/R0DSStwowHUU71BZNMZB2oGWOUQGC+
         i7Dst6Usa9Ni9pC/Iq6BhE5GxGYMLnVHszGhNMGj88HX2jQd0UWsAwKnoklHizVd4zro
         fYm3++WGVj/sPLwMppjeqXqofgGtDRgiggJZEsgkBDL6nHHts0Mr1QPlg4ANdIIzWf5Q
         pD/Ah/600kOSd06dPsrlElAQMhqW3zzhYVvcYsGfneReB9+sAJsfGc3bNDlEmMsYSWJD
         VTRw==
X-Forwarded-Encrypted: i=1; AL+hErHoixtnB6W2cxpkk6z+AaHb0I3Z1u57DUfnSlhGVA6vztYzKtEMoR/mtwQHtOEPWZE2AT4OrWQiuMiUtbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF27GQsuV0FbPd3bC07hThNJlS3E4HoAm0elQw0uTCDBCRbIpxy
	6Ma4oX94fogtWxiyUFp8G0OW3bzOcIqTNP9iOWGmw905brOH5bk51QEybuaZjFRpiiU=
X-Gm-Gg: AZFdTZehKSkX8JgoTZ7YF1RvChxqWMNhSuZSM/Vs5096wPmo6DrykJFc4HGjhZt2ZPz
	VRGFpCRx3D+lxjKxSkvi6IO+H1J6WfR8GXlmz6YqURsoCAoew+EzJOECKKOKBlFbLPZBhtY3uJ6
	BmFVsc2J6RryXU03hZnRew23V/OSVXDY0G22WA3+jmoiMT7y50+JsamwUuy1y1epc1AirwcgO2w
	lMhEoWz+UBO6MjVcuWP1wdf1PHeI33q2valUjpHgr8DGchu1cIMFk5pfBi5Z4tCBR4FT1sWgMGD
	3EBiTzMKqPBTa/OvFtlRptHt8GIV6RZltGP18YY1/J8xM+rnb3dmry9XHHI60ZqoUYatXE8GRo3
	pzOJVeBLrN5173CwyQ6jfzXhkBa6XIwu/kwlJ0zrcCr035pqHHjfh4L7us5UTchkDiVS+YEveVX
	2KWoFC54Pd8fNgASExyw6r1doWpfkPVWt0Mi6tXv9Q9RI52QHAyyBSmmcJc/Z+eD9hiwr+JloFR
	EB7JXVfz2En6HBetXmkE5pLCzctAmsxIE3LKp3wDnBLVRCjsXivqDFr005lecTP7pW2WvPrvRwG
	SDIWrJeEUDvMQdic0tD+el+ip2BnrAECcY/egUOl1psdmFuVOfTXlBsS8A582Q5UpuayQx1eibM
	F1TNLwWbGLeoz6TV88ZGgj9bkPk34
X-Received: by 2002:a05:701a:cc5d:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1c9b7bc8203mr23710916c88.28.1798620133654;
        Wed, 30 Dec 2026 00:42:13 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.42.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:13 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: cuiyunhui@bytedance.com,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/6] drivers/perf: riscv: Restore event state on SBI START failure
Date: Wed, 30 Dec 2026 16:41:56 +0800
Message-ID: <20261230084153.81032-10-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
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

riscv_pmu_start() clears hw.state and sets prev_count for the next
period before asking SBI to start the counter. If START fails, the
counter still holds its old value. A subsequent read can charge the
difference to the new period.

Restore PERF_HES_STOPPED and PERF_HES_UPTODATE on failure so that
subsequent reads use the saved count. Enable user access only when
the counter is running. Treat SBI_ERR_ALREADY_STARTED as success.

Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 2a86bb4dba34..e106c24524d8 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1170,9 +1170,12 @@ static void rvpmu_sbi_ctr_start(struct perf_event *event, u64 ival)
 	ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, hwc->idx,
 			1, flag, ival);
 #endif
-	if (ret.error && (ret.error != SBI_ERR_ALREADY_STARTED))
+	if (ret.error && ret.error != SBI_ERR_ALREADY_STARTED) {
+		/* The counter still holds the old period's value. */
+		hwc->state |= PERF_HES_STOPPED | PERF_HES_UPTODATE;
 		pr_err("Starting counter idx %d failed with error %d\n",
 			hwc->idx, sbi_err_map_linux_errno(ret.error));
+	}
 }
 
 static void rvpmu_sbi_ctr_stop(struct perf_event *event, unsigned long flag)
@@ -1786,7 +1789,8 @@ static void rvpmu_ctr_start(struct perf_event *event, u64 ival)
 		rvpmu_sbi_ctr_start(event, ival);
 
 	if ((hwc->flags & PERF_EVENT_FLAG_USER_ACCESS) &&
-	    (hwc->flags & PERF_EVENT_FLAG_USER_READ_CNT))
+	    (hwc->flags & PERF_EVENT_FLAG_USER_READ_CNT) &&
+	    !(hwc->state & PERF_HES_STOPPED))
 		rvpmu_set_scounteren((void *)event);
 }
 
