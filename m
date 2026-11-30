Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079739;
	b=Zbm0SBqqvN8sgx5JC92Yv6JOLdrLLGgbwU7kVo9m8viOA/lhC4eX0QouoJN4VaxTlVXq
	 yAvYj8Yu/5neTutXLLt5tcgcleJibHFNBKUBFRGvuQLKy97OdFqlcWVuFQj3S+lR8Dr58
	 WDgnsxM61xPCo71jv01vWtShu9+YhthAnKE6/EOQPH0Hwwllo1Fcy2YOQrep+QgO+N8At
	 a/nBY0Tir7CYd6GC0Fmja9v3QCn75srQBEx5j8HsKb5lbn/e+28jQWaz21NJVGGEhUUrF
	 NQk/Nc3l9VwxaPgBK5Tt44LEo2bGchdOSgLQTve/jNTg38bNblSr3cCUyTbrjQj+omQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V8w8rGLdMctPczgiB49iA3mUsjKZqDMDWlGd9JdiOSw=;
	b=LTclEDTlwpBAoCdIJe3Jc7KEyMo1Ptg/TDMb1C7KFwvxFHGnkDIR94ie8MSoDSnGUaLv
	 yCY5+3nYqGQexJ6mH+nb+lFCcoaZFeFaGIukmwqmv0zkGBs84M2NTwOOX5BPHXaH+GDwa
	 ALOQE/P+5l0JZyFgyHS9MgMRlNR7toFAqaBYixGtnYnskOiJpr1BlhQreWzg3wEw8cM3c
	 IUU/6waZZLuxE2YNHoQRPx05KjK0Vn0Xu9ac7BIZPSk9y1cn50H4WQpBE5f5p92o/B/kw
	 TE/DSnH8OCozslGe3Cr2jmqpqyc597NHsmTpCDNPQmGbQGmJFBWevL8Haqc4VIy2Iwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=TBXsR3ZG;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DEB606A330
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7DEB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=TBXsR3ZG
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-15ea896ddc8so18171416c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796079738; x=1796684538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V8w8rGLdMctPczgiB49iA3mUsjKZqDMDWlGd9JdiOSw=;
        b=TBXsR3ZGEHJPyhQ9mFQT8EWnDsGap9ht2YtpObwRlMzFFpraH7J8TCWWLihoIUNT45
         kTSJ8CC839ugmjrNxm7jmxCHhg2Du/eM8SR7wijkFzmnZk8qHly9xXfqo4Js3WxPGXF3
         0aVyQlYGq7Lt2XsSS74aiJ3+l9U8Hd11qz4OGnVt81hUolaw9jqxxvb0113H+dgfErwv
         Q5WcK22HlEvK0N9KuZBWNf7FLuwhbCBAxcEGTiFXB+9Qut6ytSl5Cm1y5EbbTzAHfJzP
         etx/mcuCpDyBKiqp8za1RSng7/x32TgULvBIfaktlkf+f/X3eLnaN0BkSg2j/LvlOM6Y
         2xpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079738; x=1796684538;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V8w8rGLdMctPczgiB49iA3mUsjKZqDMDWlGd9JdiOSw=;
        b=O3bbW679WCB2UWSCVCsAo8cTv+OMCqHQ1Zcgfutmoea1G9Z1wPFos0shp8PMVkNl5d
         Sbel3IaJGSS0z+K1pUzVuj6z75rlt0BwlvKSrjLEvU9CBmwbjKcc2gWHoO0ndwaciSOe
         tYjIKWD2jIm61vwHL8PvYFGGUoQjqi75pMcJLRMzOdx8q/MBY/g3R2hOHMI6gIricyY3
         Ip6s1sG/0VN1XSCvZDVKAKP+0F4LU5NFyYPdEQoWNQ4S6ja3n8aiU/+sfuyDl24fTQ9p
         +HPgoaoYqtVX+HNjQEtCzArsqo6Vpq5MASISZQzlj0IzA6elzx1wCdkJbSFko+u0zNp9
         VnRQ==
X-Forwarded-Encrypted: i=1; AL+hErEE9EadPZFQWEpIpO6pbyNcvzTd6t32/BiABRklGWYC1wIFZuCF1BYv/8B4ncwf9iHmnk8kSmcxU3+y1Ts=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qzqq7Kb/6EsU+krCoNHRyJFugybZaLKwxT8OJ704px1NV1jA5
	SE6iPq3NJurWpA+pXIe9ORGsSoeRbyia3yiqlK3lYJ2Uc+G+1WPtju5v5GtPAUSF9A==
X-Gm-Gg: AZFdTZcsObYzOCdowkQBg9gmew+8q5zyCDAC0H7OMgWPQm0NbuF+bvRShIH6sWrWp5i
	Fe9XRFh89anBY1xTOnnXjV+JrC+ZVW/NlkH7FNDknrV8qTVp2/Z2AAL3xX3UdJ0wvGfhLgHbIrr
	oJPupoC30aPLsRZNQno1TTFv2kiEpdWubHLrNS2HRVny67M9JUltnzjIm88LrdO7wYaBAi3jCjb
	u9ml1a7bzUYpzJeYPmUs4cC6f2S15G3F7tgtjjcSKJ5hV1gK1om+TuZv0tCIh6Nn+ZglWYugxjN
	JGRfgZHMtLVaqEvx9mVxAItz2HPBcFbpOvfXcMHP4wwkgw+bUHRsLS0e7z7L1/8ApXHZ6M26kae
	JQnr/rl37fTwxa2UPGxmwN1yWnX8snioybYXhKUVv1dW5hr+nBwCtGTm3eJbyPkI3DJRE5jGhSr
	BTDmABMOBcU/XFdS3szKvBIAW6V0f6oxAbUUChfh7ARQ3XCEJL7bsdJSOUPQ2f+aDwMZ+FGjKEd
	JrpbZAO4YMSM0daK+uAytTSXZlNLEIwJDqX2n983DPKp8lpAoNkjTo+q8u3fTBXKpJLN0A9XxVH
	A4HTP974QxdVPycH3rM5AaA+jvFZ6VdRuUzWcPdqqQq2IuWpTJSWXoVfwgEvexTR8XIV
X-Received: by 2002:a05:7301:6184:20b0:386:b006:c8 with SMTP id 5a478bee46e88-386b0060806mr25240956eec.35.1796079737832;
        Mon, 30 Nov 2026 15:02:17 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm29157057eec.27.2026.11.30.15.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:02:17 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Xu Yilun <yilun.xu@intel.com>,
	Tom Rix <trix@redhat.com>,
	Moritz Fischer <mdf@kernel.org>
Cc: Xu Yilun <yilun.xu@linux.intel.com>,
	linux-fpga@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yang Zi <2959243019@qq.com>,
	co+9f3b5ea84e1e6799@bugs.sh,
	stable@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH v2] fpga: dfl: Fix NULL pointer dereference in dfl_fpga_feature_devs_enumerate()
Date: Mon, 30 Nov 2026 16:02:15 -0700
Message-ID: <20261130230215.673652-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

From: Yang Zi <2959243019@qq.com>

The build_info struct (binfo) is zeroed by devm_kzalloc(), but its
sub_features list head is not initialized there; INIT_LIST_HEAD() is only
called later inside parse_feature_fiu().  If parsing ends without ever
reaching parse_feature_fiu() (for example, when every feature header in
the list is an unsupported type), binfo->sub_features is still all-zero
instead of a valid empty list head.

build_info_free() then runs list_for_each_entry_safe() over that list,
which reads head->next == NULL and dereferences a NULL pointer.

KASAN report:

    BUG: KASAN: null-ptr-deref in build_info_free drivers/fpga/dfl.c:950 [inline]
    BUG: KASAN: null-ptr-deref in dfl_fpga_feature_devs_enumerate+0x59ba/0x60d0 drivers/fpga/dfl.c:1611
    Read of size 8 at addr 0000000000000000 by task syz.0.2/1096

Initialize binfo->sub_features right after allocating binfo so that
build_info_free() and the other sub_features consumers always see a valid
list head.

Fixes: 59c265babab6 ("fpga: dfl: store platform device id in feature device data")
Cc: stable@vger.kernel.org
Signed-off-by: Yang Zi <2959243019@qq.com>
Reported-by: co+9f3b5ea84e1e6799@bugs.sh
Tested-by: Xiang Mei <xmei5@asu.edu>
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
v2 (resent by Xiang Mei on Yang Zi's behalf):
 - Fix the whitespace-damaged diff of v1 so it applies; code unchanged.
 - Add Fixes: and Cc: stable.
 I hit the same bug independently and reproduced it in QEMU (ivshmem-plain
 bound to dfl-pci via new_id); this patch fixes it.
v1: https://lore.kernel.org/all/tencent_EFA15EDE0B67CF3347A9EFD9A05E6A620D08@qq.com/

 drivers/fpga/dfl.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/fpga/dfl.c b/drivers/fpga/dfl.c
index 6f5fa7b2fc54..700540ffd31e 100644
--- a/drivers/fpga/dfl.c
+++ b/drivers/fpga/dfl.c
@@ -1589,6 +1589,8 @@ dfl_fpga_feature_devs_enumerate(struct dfl_fpga_enum_info *info)
 		goto unregister_region_exit;
 	}
 
+	INIT_LIST_HEAD(&binfo->sub_features);
+
 	binfo->type = DFL_ID_MAX;
 	binfo->dev = info->dev;
 	binfo->cdev = cdev;
-- 
2.43.0

