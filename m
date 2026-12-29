Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526705;
	b=4a3adFnPMYGR2s7G3ejQY4Uycp4mGe81dOGSlJGdly8rT+5JwwD64di+wuwOx+euAXl6
	 rBHTVc47nlXFo0nh+K7k16Q8tTfIgHMkc3OXtWPWaPLAe+NQFPh/Uaj0w7J5M9RfZp+Mp
	 UKJ/pYqDOItScCN5zalzJ/LfLurvIt7ILjNbb/PaJ33JzUD3XRoI6bxj6k+HhAJBwImIM
	 CQGfZgpZsn4SBV43baR8EhPzcPCZC+xRWKmMODJMEZSqgIRFU/v9BnUXPaeBjDnNqGTzp
	 wQhT8mgLkYmBSEb8zcn3qD6GFPXcll/Cl6QcIGyzVrkJFdom/K4kz+29sX3VSNZe4fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=StiDzQFhPeoj59lFjV3TlK5ge3OvB8CL/MDjPqMaRi0=;
	b=KvxLdFmVlzkZLAkOiK4X7nr4N6tcmor9CMOW5IzU6+6xYqgwFvSZjefUxgCBxcDNQlDx
	 92RcZq02ZOs8q3mNYUWwvvQk7JhOJbNYxsP8dcvm2vxOfH047tiUzCADllQuCEb8xbTQI
	 H3UBzqn4/BYcRwryYeUzOlK3Xkj59cIQhVwcSju9fAdwkwcUQWlWyIWpOfrUdlzUCOBCR
	 K9SWs9IahthxUfm4bOLVBWXtzyP1lqfricJlgJakacPgMwquVDruHkIb0EZP1mHtEmwfO
	 roMGrP01I7HETm/QtYP6YpVOQm8erN5wkR1/uFDdG6W3+eQFUShn55KBDM6qPe7VNQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFpNxBeU;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DEC606A689
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DEC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFpNxBeU
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso2047717a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:45:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526705; x=1799131505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StiDzQFhPeoj59lFjV3TlK5ge3OvB8CL/MDjPqMaRi0=;
        b=bFpNxBeU/AToZCUGHSYmCIxHx936/2bZBmbhjofsXapVH1JvdbTrbo2SXwuWZXCKlK
         ujq2Y2UCp9VRCHP8w1TJmUznxnzgvDFN7mnOWiYxOvBC2Y0RFe+2iL1UugvN3N0JxeBM
         FOcOPEDFLLCvlGeIrwjoHEKYyXr7gcvYSO/x0Ru6D5c0L6Cz5HQm0+wyzmL63YI5ByLR
         qk94DL3nXECX+zfVSW0/N6fIc67BJ3eiBLsB98/pfOCPaUAYMvV0V0pCDkwariqjRyRs
         wxhvvYM+Ywt+tb1Mh5OcQgXiSkidm/a2kXyQdxjeiqxCYPtzF+TyzZYd40eQ5WAL+OO+
         ym6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526705; x=1799131505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=StiDzQFhPeoj59lFjV3TlK5ge3OvB8CL/MDjPqMaRi0=;
        b=p/1zpxJooGVwdbYSMzyWtkyTH8hLj64gyDa2Ru0/TCX5Pi5OAukGjZwz5brv7Qdlb5
         enx57Ap2ySyfQVK8sRMetmQpJt2drGIltpSCy7IrhRFyXn4Zw37VXZ38WjNbYY/kB23x
         8NCv9PBk7KeDBmC6rMoU7NonfyPhd0mcF3bsVyd1JApJUpK4yIizmpKFq00NZHu9dby9
         6uuCS5VKeF0v/MNnEGMO+hU+ouSHYwk7wXQJ+hH09rfn5SrlwKCByiykNguMZqEo67eh
         TIHbAt96BLgfyp3FoHFhE4HuV/jve3Rbm/yMh2AF8DazEuY4s3wwTaTU6IrCfC1U5SPJ
         SdwQ==
X-Forwarded-Encrypted: i=1; AL+hErF9R3X8a7z7mN0gPyK3BlYpIwAuHMXavGqFN9hGE9mSTm01KQg4tIdyGC0DXDv/0ThE/5ivAC3ledYVJX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWMNWogKI7TIuqutf0RJAi+PsA4IanephlbQrY0HHJ89RzR3we
	0rF1CbqIv7k4ZUCdN99Ao9NwmYjWsDT9bNgZ+0D5uMKqIUDi8tAi+2VqEjgj+g==
X-Gm-Gg: AZFdTZcxB9XcoOL1xRFn5uww5j1YJrdTNnW4ZfFaKGYUmfXWtJvKf0LmFwsgBS3VsYl
	KO5zc/d5cWDoTYqB17ica4KpQXu+pb4JxfdtKDjPDHFCxVqt1+8opxGha96yEbb5fqckZRj71LE
	D3mOqZkaMxejPqvEkiBU5e0VkbxXa3FyYel+nQ6yK1075s5jluKOazykOCMYC+gDt9H12dx95p2
	G7GJ8wukCt8cTUz039sVtUI3HkDw5WNVXTZL+6nWSr3VRCFshUsX36ui7zGtBQ8GrLIDamvrOr7
	op2+RJkZpxIsLPkDhlYqtBCkrs+JAXEclAAlQ0CxNszkgjluzLfcYFVa3EJUS/FgOn/t4h3y09+
	lfSRJFbipBQFscfkyfSg1Qum5g9wf+iQRau1Z2ZPJ/bG3IjpkJMXpH5E1ffchAIlFka6D1OO2b1
	votcO27HP0WYHF5JW866t5mNnePY+Yl+Y1B5uMZzdPikIMeUYGjThX/wjlf82/GeV6tAKKx8byz
	L2GCvwHVZGaoMGoi0D9i0n3vugD/411tH82EpFn9L6dzWL0R1cinxOFTriJLLSnfbpzFlTK3LJV
	st2KF8OJQo/n/L7tDzPG8y1gUnXC10I25GsQ4G8A465AZg==
X-Received: by 2002:a17:90b:4c48:b0:3bb:a838:3e42 with SMTP id 98e67ed59e1d1-3bbbb450b55mr16687164a91.16.1798526704731;
        Mon, 28 Dec 2026 22:45:04 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm2257839a91.7.2026.12.28.22.45.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:45:04 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] intel_th: msu: Cancel msc->work on remove
Date: Tue, 29 Dec 2026 13:44:55 +0700
Message-Id: <20261229064455.430223-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229064455.430223-1-congnt264@gmail.com>
References: <20261229064455.430223-1-congnt264@gmail.com>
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

intel_th_msc_interrupt() schedules msc->work on system_wq when
msc->stop_on_full is set, and msc_work() calls
intel_th_msc_deactivate(msc->thdev). However, intel_th_msc_remove()
never cancels msc->work before freeing buffers and returning (after
which devm frees msc), allowing a use-after-free if msc_work() runs
during or after removal.

Call cancel_work_sync(&msc->work) in intel_th_msc_remove() after
intel_th_msc_deactivate().

Fixes: aac8da65174a ("intel_th: msu: Start handling IRQs")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/hwtracing/intel_th/msu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwtracing/intel_th/msu.c b/drivers/hwtracing/intel_th/msu.c
index 47928dd7d1e9..92a5b5096a46 100644
--- a/drivers/hwtracing/intel_th/msu.c
+++ b/drivers/hwtracing/intel_th/msu.c
@@ -2172,6 +2172,7 @@ static void intel_th_msc_remove(struct intel_th_device *thdev)
 	int ret;
 
 	intel_th_msc_deactivate(thdev);
+	cancel_work_sync(&msc->work);
 
 	/*
 	 * Buffers should not be used at this point except if the
-- 
2.25.1

