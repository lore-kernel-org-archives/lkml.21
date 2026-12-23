Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030477;
	b=DaOPEm56ELjFVGOewQ2LxQpCbF3XpFlbF3agbvGYcVaW9XDBc9N0io/vsvm1+RG5fmLF
	 ZkaKNa/a9GDF6UtOoEmez7pDfI3StDLwLYDWdf7v7LTEDuOC8a66t905H6Y8j5Kw16Pkz
	 65UmtDSPHJqMTfL6tIKnZurKO5pa+tG8To85y92Bl8D9oScRWV4JjdgoMXgcgPfwK6zEn
	 ZNczwrjQFMYu43I4N7f7alZC9H0REpKnRy+o+29ZLpAjnU+ftvz9niHmkMsqngaiBCqwI
	 U+3sWiJ8hd/93Jznr/iinVxpkCLQaA0w7FskD3IBL8KoDfjf2ZFGnzodf2DKw3akvUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030477;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rZGx5mu6nZdiiqPzkBeNLM0/ukbkMQW14TNNN5DS/dQ=;
	b=hghLWLDzbsVV7kkV7cUFeY5mudWPaj9kazXXzvQ3uxppNQ+xl1CWXPJj0sOZOg6fipfV
	 4kCnwklVJo2IefWFaO6ctK0I9PTfUYi5N9UGzsJwRJAru6JEAjaY9WZf3e45nHlJtRe4Z
	 MnvBUKTxKzydS8YwS0QdYk86jx77hNZrrNCoy5jh8QT/uDFZ3CA/WgeDgAhY1OWEgWP4G
	 3bZ61Bg89vNB9cjaIS6MyVxrJdL9c801RTAtk3jw6dmXgQRRqXDobfMMYclajWXj/JIGn
	 I5u5+1wuKfnx21uJReKXycGR1ngxfCYs0oMR1pa7i5kGzSsYLtdVVvOvJiyUY/XJdMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rn+Lc2Sy;
	arc=none smtp.remote-ip=95.215.58.55
Received: from mta1.migadu.com (out-55.mta1.migadu.com [95.215.58.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC204606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC204606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rn+Lc2Sy
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rZGx5mu6nZdiiqPzkBeNLM0/ukbkMQW14TNNN5DS/dQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798030473; v=1; x=1798635273;
 b=rn+Lc2Syf6XxxxpN0+zREHR9UrX0Kr+JMUjAwvfQdlfxA5/3qq/7Yjup8mPWmkZfjsQO2KK2
 Qzb/YDltF0hXZkWZ4k1mr/Q+S+tdy2JuqzIBcfW2ws7oJDL+6y/ICEoAylwozaN14PtG7PKygaS
 hKCHmsVZZqAUbuQ/wcxZ1rhI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e7eb7437ddea7253;
	Wed, 23 Dec 2026 12:54:33 +0000
X-Mizu-Trace-ID: e7eb7437ddea7253
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 13:54:29 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: linux-wireless@vger.kernel.org, Luyao Bai <bailuyao1997@gmail.com>,
 Ping-Ke Shih <pkshih@realtek.com>, Kalle Valo <kvalo@kernel.org>,
 Po-Hao Huang <phhuang@realtek.com>
CC: linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next=5D_wifi=3A_rtw88=3A_fix_skb_?=
 =?US-ASCII?Q?leak_when_hw=5Fscan_probe_buffer_alloc_fails?=
In-Reply-To: <20261222215149.2691389-1-bailuyao1997@gmail.com>
References: <20261222215149.2691389-1-bailuyao1997@gmail.com>
Message-ID: <46E30662-B9DD-4D00-9AD9-F0E6DFF56FF9@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 22, 2026 10:51:49 PM GMT+01:00, Luyao Bai
<bailuyao1997@gmail.com> wrote:
>rtw_hw_scan_update_probe_req() builds the probe requests on a local skb
>list and hands the list to _rtw_hw_scan_update_probe_req(), which
>consumes the list: skbs are freed as they are processed, and its out
>label frees the ones still queued. The kzalloc() of the page buffer at
>the top is not covered: if it fails, the function returns -ENOMEM before
>touching the list, and the caller returns the error directly. The list
>lives on the caller's stack, so the probe request skbs (one per SSID and
>supported band) are leaked.
>
>Jump to the existing out label instead, which frees the (NULL) buffer
>and the skbs still on the list.
>
>This was found with a static analysis script. The hit was then checked
>by an AI code review agent, and I confirmed it by reading the code.
>
>Tested in QEMU with a test module that builds an RTL8822C device by hand
>and calls rtw_hw_scan_offload() while fault injection fails the page
>buffer allocation. Without this patch each such call leaves the four
>probe request skbs allocated. With it none is left.
>
>Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
>warnings.
>
>Fixes: 10d162b2ed39 ("rtw88: 8822c: add ieee80211_ops::hw_scan")

Cc: stable@vger.kernel.org

>Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
>---

Looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
