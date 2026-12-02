Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240211;
	b=lzpLDsG6IssNNkBu0TF5ID7zqCgDRYIy+ZBvF2vPL8Z3h3VksZkRPpshzah5DT0CR5VV
	 H8aivFIh7wje8OgASIS7dw0hAqdxwpODWi522f8wn19VJ6JYfq5LQ6TkoJgEjCpKBy77m
	 KX1Gaa3fLAnqSWFkCBLNyekWdFHLgk6JKW/6JlvrFxNzee/KOPYX0FWqTjPb9hkZDtPkq
	 0T0OY83dEF1xm99wW3D6qJM97fX0FLe/1OFTE2pt5w8954UrlZaYOHUhQp5tkPiJg/mjV
	 um92v9oPOnCWYIuQuFeqpsg//mFR6V/YvCbSglnVcoXaVXQYqWQ4+Y6PMK/WtQCV5BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qwmOmieqOGzT4IoLKhV92eQ8oTB0H4jQlW85fEIHA+E=;
	b=Rcyq8fqg8oQIbui+ohWExkH1rETNLt3s/t2HykIirYVgBSFa/m54bt5zy3RWRJmr9kHI
	 Rf7v+iWcCsgQG2Go+wF9y0jDdVayU5cVqm72Ee8qnRWvoPfnlyOrds/Y4eYE8eweLvhd+
	 e57Z7SZNjvehqT871zIVqEHC9sQgFsd2YNybyEKuV+4zOlzd/jVGi+fQoUVEeqwsn85xH
	 IbmyORvqCLkTOeg43rZFKvm0NJ1SORSHXq0RFz1unsQlWPwv56LVL3sg9TTwhJLhWB/UJ
	 ytLfPXzsDKytADOZWXKxd6plrhJVfv2FwdDJ6pGBpl1bXQeof+rP8LY5/K8YJfgKe1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IlJIqQV+;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDF6606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CDF6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IlJIqQV+
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so92485695e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796240210; x=1796845010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qwmOmieqOGzT4IoLKhV92eQ8oTB0H4jQlW85fEIHA+E=;
        b=IlJIqQV+uZGQSEtShWnZOnL3Q5KEGo7GCz9ieoPoUnIEqaMulqTJSkdkc+trK9qMe3
         oRPV57y7xENLHLu8j18lnZ+dfOGcTSnDC8LWkssirl7+YHiyuh53K2yop9jKTKXHCJ0o
         QpcjXZlbqFYsM2Hw/LBhOyVOsFea9eIkwtepNXVRTN1A2GQhVvJwDblrIUKNUsFuMGgh
         je/3lnSHRGZ2W0QuzWqM732eVUPzG6s/Z2TEku85hhkdqbBSzdfsFAnqVBZOvml1knE+
         2aopvKV13iJmto6aET57N8g2Cnnp+cgqa28jWYL7Ib3OKxcqXX231IrZoAZcSa+4gXVs
         ObSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240210; x=1796845010;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwmOmieqOGzT4IoLKhV92eQ8oTB0H4jQlW85fEIHA+E=;
        b=mFetdv1ol3TzDCy05iM9rxDzlMp2wc7odlxe2yXlTc5RplbYOgF8bjV/4PXv9frUxQ
         xDfFWT+fme5WrP7PRaANyuwsoG+TIPMeja0Zrk60oB087Au2BBzH3spQA0h7gCP2KmZB
         MpVqTcLg03E8WBN6aX3sruBlUv7jfqjr6SRaxEC4OgfTuGZIM07nsIZ8x4vK+6VM6dvC
         de8xwUn2/haSUmaDvbTIny5a8uXIzE6vK5b6LxSkryQ0lap9lDIiMyJki4535lTaAh9I
         rgHORccPoGiyWPaXKevP3TaT4X+DtXYDI0ZZIWl5crmf18M1xbAIbc5uLKIipw6ShiJh
         snYQ==
X-Forwarded-Encrypted: i=1; AL+hErEAfBlqjx9laxT9Ff35ixzgC6RYagGJ5eComiRtl9T6A9hWEckfvpK46ujaI8KJofBV0yzAPXxr25G31ps=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VlGQ3pKW4mcAEiYJLSqXcL2SWycF4cobDnu7R4+gDpcPRzn5Y
	eMQgxbMaW86RGHTnVBEb0+X39BlkJ110aWVsSyr04L7atMpCB1fG8RId
X-Gm-Gg: AZFdTZfWKCJN96hRNMpTD5mGQjeAxzpzk3JBKgzcyPvAPhP9Kawp2jArNiYIw1s+gPF
	6XJ4TNEwDl7HFbvUf0TlE0+gC60mBioqnT//CyH/OVz+/rY5Jll6yPxMKvgVCc4JbH8c1W1hjaI
	Vi87Aa6NUz1SzQXVlo2HqrgXIoIYy3Ug1y4LrnMk8B2jFxdiBlQwHa9w3yWYrPz+EJWaQP2oBwU
	iltI/YtB44jH8gHvVaSLVrylrzXAbJ1KxI4rMipcPRvfpsDb5Dq0gbGhZTyRwudnUoAavADc9tL
	fLKGmKKACxIE7l3uW2Z7kYodvG6XeAHuxvlX5mwqrX7AKplaO8WF0ZPNoiVMQly/8JUL0lb2Jst
	ANuLEqJDtji0FO8WPgx5omqzy/nEobeGvptg5HvfHT4DD/oaa3+vB4tqs5EXYQGxy0GAbR2RzYO
	x7tBYz3dWrV+SsT4rYh0e53BroPggRwrebQmXHg1hddfWVRZ3Pcv/Miv2K6mW8QvCf1SZc+0kpk
	Nfhm8O8Zt5koVUSMRl70vlHwmSrR7Pf0xFZz4nTWxTIvQXf/vPx1ahD2s4fVRCbs2eUrLkkB0/A
	Gq1ROxIqtLtZQYooyibHdBR7EIC1zoL9VzME
X-Received: by 2002:a05:600c:4514:b0:4bb:6823:3d3c with SMTP id 5b1f17b1804b1-4bb888169d0mr890354555e9.20.1796240209781;
        Wed, 02 Dec 2026 11:36:49 -0800 (PST)
Received: from localhost ([2a02:1210:8229:bc00:30f4:3c72:467d:59f3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm12466305e9.0.2026.12.02.11.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:36:49 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B6rn=20B=C3=A4rtschi?= <linuxsatellite@gmail.com>
To: syzbot+144a1c0e22e53a08ef5a@syzkaller.appspotmail.com
Cc: axboe@kernel.dk,
	cgroups@vger.kernel.org,
	josef@toxicpanda.com,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	tj@kernel.org
Subject: Re: [syzbot] [block?] [cgroups?] possible deadlock in blkg_conf_prep
Date: Wed,  2 Dec 2026 20:36:31 +0100
Message-ID: <20261202193633.1258494-1-linuxsatellite@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6a807bfd.f7a79266.2f965f.0008.GAE@google.com>
References: <6a807bfd.f7a79266.2f965f.0008.GAE@google.com>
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

#syz fix: block: don't enter reclaim under rq_qos_mutex

Commit 045cbfc369f5 (v7.4-rc1) switched the radix_tree_preload() in
blkg_conf_prep() to GFP_NOIO, which removes the blkcg_mutex ->
fs_reclaim edge of this cycle. That also covers the change proposed in
"[PATCH] blk-cgroup: use GFP_NOIO for radix tree preload in
blkg_conf_prep". syzbot has not seen the crash since the merge.

I checked it on v7.4-rc5 with a small trigger: write
"<loop0 maj:min> wiops=100" to io.max of a fresh child cgroup, once per
CPU via taskset. The splat only shows when radix_tree_preload() really
allocates, i.e. on a CPU whose preload pool was never filled, so I used
a 4-CPU guest.

- with 045cbfc369f5 reverted: lockdep reports the same blkcg_mutex /
  q_usage_counter(io) / fs_reclaim cycle, with __radix_tree_preload()
  <- blkg_conf_prep() as the new edge (2 of 2 runs);
- with 045cbfc369f5 applied: 3 of 3 runs clean.

The syzbot C reproducer did not trigger it in my guest, with or without
the fix.

The analysis was done with the help of an AI assistant (Claude); I
reviewed the results.

Björn
