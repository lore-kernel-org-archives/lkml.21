Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976315;
	b=hDwbuFfRgrHovODRf7qV/QlRH6cwJH5GHXoVH5Kh1CxUc9ogtL67/wHqvo0R3MTFNYx+
	 cq5SEFj8Q5uXu3bLbnOhyUvhi7ErO+5pxq/gNLNjH4VFaapXZXmQCrJBFEroqZU9An9nR
	 Lrbky+r1Zvxd++Fb8OYimMm+3OUxjxjynkNgobQjEgXn/4j+B8NcO//LY91X7RKyJ8aEo
	 j4yIGbtVZdxOxZiryDrPS0koGP1ixAgaXa+BSXD3zisZBYLPK6aBj9JwtuzR04+F7rdCy
	 wP0EUCC6kO7fKONrndpNYjIAJw6zYWglZgfr8+WQCF+WADuCCDSNJ65Nfqw8VO5UveQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FBVw8bWndWDvnrQ8RmHuoJeW8jsRXHNifkqdBBaEx7w=;
	b=xzbHKXUYpfJLjsDiBqfQMuKRtjtBmSbFL29QVLtYoqSLJGWONbVHo9YUfnw/+htgcWnb
	 OfURVgdWErNPfFISn5b0y1XM+ZxgAIkhHTFPRgf40WVukIksy7pa12MVwr/0rsDJfHMbt
	 VZQTymcDGOtkl2anX+QZNgSwiPfSqIDGHMxQ+3mDnXBVIK3Pp/8CmB/FSPRIkMmZShQBW
	 gGGw3S4sYhdf3JPBCTFR6Mw4k4E26WAWiUn7KteKbSE6EPmE5xi8FevEMEPPd3joNZxNL
	 o92/gXH6L8LwFzzNR2W26O+8QBeKeQ6DM39wnU296kgMiEqvguVWhaL5tw4hMV7pkIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ca+QQecP;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CBE606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54CBE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ca+QQecP
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-72fdbc0d8d6so460558eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976313; x=1798581113; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FBVw8bWndWDvnrQ8RmHuoJeW8jsRXHNifkqdBBaEx7w=;
        b=Ca+QQecPT0ns2tpMBeS1m2OP7Od1HNRf6fKZ5kfg08/yXGEu2JdIEJ9A3TwHKYtrZ3
         vRQ7jZKV+xH56CyzEAKCY3EOSVFcwAS2T+99dnvSYsaJ6KvTW47zN0N4ctgIcYVrV3oZ
         ZEgUQiuUOjXiuTih9CcKCidPlVTTjkdVVFyZcPF2ZATPk/EOg7dpfUp+ImIVx2qYV9Xo
         Enu8bQccT60HbKqeMxbhxUbM6j+CFLY/3OYoIRWM5opKET+7ZTV6h8oaJh0+QqCgG+g1
         A+OWIeSpo0KFz5xo40xalFoqS1TKFA+UOrTfwm7aVJgREyfR+cImjnk4nrjp7MEDyAA5
         3isw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976313; x=1798581113;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBVw8bWndWDvnrQ8RmHuoJeW8jsRXHNifkqdBBaEx7w=;
        b=Tyn/8w45vd/xOauKqce7A1+YzhZ/OZtFBWE/0rz5laPVjf+55EmtfQsSIp31NXTk81
         k0j/D3MJ28fh94qwyYWoSHJgeC60EJDaYe7RoZOB5W8NWUAfqGsMJYWy47Qbt6Zk76b9
         52lvEPn3eJOA532BmrYfYd+cjlAl4V1f7csan03FbX6k96uTFKBSkkx0H0ns62OGw1eN
         CG+RiYW34nbq+g8WHCmnpXpgPA01UU5Fe3Q9fXqIqFxIDT6YKHSsUM9a73ZOw/ygAj4T
         NkR22PK0zSjN40Lj0njgV2FkS5FKy3HDHQCrlY1QxD/E7wXyq317HvsLgELSeCnccomE
         2Qaw==
X-Forwarded-Encrypted: i=1; AL+hErFnc5tDBSDRm+eAPb6DvrPHpjLMbvc/9cPEmDvHd0LmQ1xf6NQ2SdUN36tPrYzFBfZDl6OldeUqchko0TE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa+I13SNxtBoZlBo1tmBydxh4kgWtCHhSOoxm0oL5ZT02/DKPr
	Td4i/Br/nppwA90Si5lZdSMENds5QwJsFLJ5I5bMLQmGUH3/wvOPljV0
X-Gm-Gg: AZFdTZcgZedrReMEdapHlnbP7tWbNUf+1u+EGR84j/t2JRZY+XnXkXU7KwLMF9ro79/
	FVf3+lEqsIoPRq6K7mpQ5QQKwI4QKQmHwBM48enZcLp65yJo3tNC4M3TeRLjqY+kZig3UOyJTb1
	e4hJIxodPZy52oA/Ulat/2zze6PcW2nTknS9MlwHOXQSx+v9wlVdEnv9QUOtLnaBxRzdrC2AjH0
	I9JEtyYO9olWHZIbblRa7FyQvlqImGIlSpbzSkqkaPCGnaEyIwr0pdIc8cwFKQ4ZXvR0f9yXlfx
	+RS5iE3cvIPsV9F9mAZmufixsuyz+WV6hwXP3rKcXhJwjxuqq06fe9jDgB/2bveyQqNkuuFxnXx
	2GIQNhfc2lmIcNkqV4CVhYg0/tUni8MYn9xyqRyuMXuHIRMpmIQaBhQzGzUQ8he/J2JhAoxZnLT
	1qVLTBf4GsnkYASn6+tyCjRYydEzCcFuwNn9GXF6RCosr/Vk4s5Y0XFe4QqISXmorW5tEJtkODb
	4Fn5lnnc2hk7MoQcTsOq3lPEmHBN3i6ka1ElPxl+4mOm/MplSbSiNJWaygeA1E4RuiCzs4mbw6H
	dm1ruPCrTRoq/fQBfH0W4aEp/G7RibnZMGz6UJjo60xJuDPuJJBCt2mwmEP0eY82c7bLgv67Lxs
	ulDyr6q0KwclbDndEG16XfqyGNxgR2hRPh5Dw7p4itcBVfEXMoWvj8QrpxA9y
X-Received: by 2002:a05:6820:f027:b0:71b:bfbf:d457 with SMTP id 006d021491bc7-73ac6398c64mr2697713eaf.50.1797976313264;
        Tue, 22 Dec 2026 13:51:53 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-513118217e4sm10373557fac.5.2026.12.22.13.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:51:52 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>,
	Kalle Valo <kvalo@kernel.org>,
	Po-Hao Huang <phhuang@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtw88: fix skb leak when hw_scan probe buffer alloc fails
Date: Tue, 22 Dec 2026 21:51:49 +0000
Message-ID: <20261222215149.2691389-1-bailuyao1997@gmail.com>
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

rtw_hw_scan_update_probe_req() builds the probe requests on a local skb
list and hands the list to _rtw_hw_scan_update_probe_req(), which
consumes the list: skbs are freed as they are processed, and its out
label frees the ones still queued. The kzalloc() of the page buffer at
the top is not covered: if it fails, the function returns -ENOMEM before
touching the list, and the caller returns the error directly. The list
lives on the caller's stack, so the probe request skbs (one per SSID and
supported band) are leaked.

Jump to the existing out label instead, which frees the (NULL) buffer
and the skbs still on the list.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with a test module that builds an RTL8822C device by hand
and calls rtw_hw_scan_offload() while fault injection fails the page
buffer allocation. Without this patch each such call leaves the four
probe request skbs allocated. With it none is left.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 10d162b2ed39 ("rtw88: 8822c: add ieee80211_ops::hw_scan")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/fw.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant and checked by a separate AI review pass; I reviewed the
analysis and the change before sending. The test code is not part of
this patch; I can send it if that is useful.

Based on v7.4-769-g64d0b2eb8742. It also applies unchanged to
next-20261221, on top of commit 432441d951ca ("wifi: rtw88: fix skb
leak in hw_scan probe request length check").

Not changed here: when rtw_append_probe_req_ie() fails,
rtw_hw_scan_update_probe_req() does not free the skb it got from
ieee80211_probereq_get(). The test shows that leak with and without this
patch. It has a different Fixes commit, so I will send it as a separate
patch.

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index 945fedcd375b..cc2219f06962 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -2053,8 +2053,10 @@ static int _rtw_hw_scan_update_probe_req(struct rtw_dev *rtwdev, u8 num_probes,
 	pages = page_offset + num_probes * page_cnt;
 
 	buf = kzalloc(page_size * pages, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
+	if (!buf) {
+		ret = -ENOMEM;
+		goto out;
+	}
 
 	buf_offset -= tx_desc_sz;
 	skb_queue_walk_safe(probe_req_list, skb, tmp) {

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

