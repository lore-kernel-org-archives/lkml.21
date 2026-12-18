Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616397;
	b=JqVSkhm6wHWQS75kYCKu5oAU+lsMkEHp5Dt5hP/eQdHjlbwjx+qSBWn4vqczcqCTSHqM
	 uq3ZBNhYOzSOcJvZmaI2puG6VRgCdAEfOQ8hpI/CqHaOgbX+qd19hh/1xC5dnyKZgURC6
	 l3alfGF1oVWDJWJW+6a9BK4indnkgxoPFEg28vLHsO55UD0Yf7TuisYCid+sPRW7ev0Y3
	 14scnAJ9WCyoHBDyVsOd0oLwxTo4xe0+RgJNJwgEquqwjZFxUZ7viQI7emN70mX87hFF+
	 AqRR03hfLBzVbYGy4BKB+DR0BqetyzXM+vFC26TIIgs0dH/RyLdDq0ftFFzGKHeikqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=QBgN7zdrzF9l9AexttwnLLvixCX2IASXPHqgSTj3UQU=;
	b=U8q4K9rIHRcHYCxa+2dBi1iq6Tx2wjSTmFlckuulctGhIkojjnu2ch6hqEBamjcpMbLW
	 sUBIBdts6pgaZDSODh7sdqt3uquH3qvfiMj/6+G+yGw6gCtWdn4BlFxbGwCs3TXHJuDfm
	 OQhwRxLdcmH4lX65yGCX6RIgOSqwk+rN9B7nJSC69zH3jpROhNDiPHQo78sRZbPIpTdBv
	 brqNRKyae8lNRTkjsOxmu7La8LMxrxA6McU9qHO0i4Dk8LcOa962aDiWIjwQP1JDKAHQs
	 fCO6a5wauVvwSRnUW5lBL0DMznXMEnhu0g+6ArH7ZoM8Fes4sCW7JDTXKPKuNo8690w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmT8WiIZ;
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2119A606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2119A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmT8WiIZ
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3e6d57868so1151365a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797616396; x=1798221196; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QBgN7zdrzF9l9AexttwnLLvixCX2IASXPHqgSTj3UQU=;
        b=vmT8WiIZiYX8RcJuSCGuYK6eONJUcMBk3UuKvndeWgdTeJnaUaE7V0nFSVs8hv0gxq
         esS8/3d3+ZLDihC1OsOmUZ9RguUCuIpusvANhJZhRnwRHiEFHenKsIyJDczYvj1dwJ1f
         0qc75bcj6PI1iyvhtuyYsNADMCI2cA4zy7o1OYC53wHX4E+3EV9XODANoFRIZWofZn4O
         DPWywuRg9UDEki7YqX+MJmxy/52re+L6T2bNiY236Ut2mvOoryQbjF6DG8eBz9fKwgqN
         /KqbLKF8sFHdCimdeZdExCN8cg4bnBlLtSGsJJIBIHIjQRvn7rtqkXjN0xXX2xYIZgDa
         c8UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616396; x=1798221196;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBgN7zdrzF9l9AexttwnLLvixCX2IASXPHqgSTj3UQU=;
        b=2yhvx/EsxWNkH9JEAigWGhuEIzlehICM0VPIiL1U2vOGOM9Z7vJBFGOSabD4wZ7Ugk
         lj6/bFY0hInhSwNMM9SS+tLh4K5rWts06n2xS+m3fgkWCQcA1/nfuvEUp9jk0Ue+Vu89
         W+HsLAR93evWC+eTH7kWWbvPgsK6kMct+l3FKVORW+MaDHx3TblVAMM4IeTBMPkPt/oh
         9ZFBC9Sqp9mtNfEpnFRVMsqMuHYtVnpGkJo0w5+8/cEhCN/QDHZ0JsjGrW36rHQoU9pz
         12fn9Q6dWpdgVqVE4qL6mMVaY2L/SfxvNk76Y6qvYGWs1bimIVlONsaISfThLAXz/Kqf
         T0IA==
X-Forwarded-Encrypted: i=1; AL+hErHMss2IRWgL4YJDI0Ruj4GO15fr/BFe5+yUl9Yl7+bd0IODm1KdEqEuXndDCsn3CCXzisUP1qislNxBL0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uESxmgBM1ehCbtNN/dB/rrcdKaD64B/PjOTxy5c+r4kZnnYMeSf
	VDAf/lUbB+Fu5QUGUSspsB5WbhPIpI8Agsf8gM9BC27+PU8OOhSYilyI
X-Gm-Gg: AZFdTZfhWL6+q75Gb/pdndsCRC/Ap6IZ8eRwU6APLy8goUc4Y3532OMg4C2ttG5mkD5
	7apbvWQ6Rqjkh1uR2P6YcSTBIZc4Yg8jSava+psmaiFYEQ9yeGMlsuGUG/m/UBGxZ9LsaF/f1I+
	6p//vfP4zIhPLmvfc9vrAIapYXJiIM9s8PxQbkBBuHNPAwPJHXe3gdbwvfNdh4B4kRO1NFu/nop
	79n9PmXh4DcZOhgzi3KufLHQLSLP3LiBR2jaPZEUfcqncu3yYt1kni1gT40a1X7kcF3RFfovwc0
	suU5m7fU0jOoljGVk2n453bgcVthtyYPEwVQP2Va7QsoXpN1tZkq9CLzOYfu4TH8oAp7dubkqnr
	dFR2uDLVYeekrKpAWcfcEaH8pXJHOi7WfTAWswyZK0P7Rlk6ML2m+AXlTfRk+6vXf3lgNZ1w8ND
	YwQOIwlUjh9CledX/jLtTEPbLH6hxQ6/H+W0MuuSSV/xF4QN6DyYagC2LCLbls5kGYlqR87UsBe
	B5uEiHsXgd+GnQpGHu9AJoQWDTRwcb93CNwCfLArsWs5a0arVd0aa9vC/aMIvinAWB4+l1LeF8x
	KkFQQVefjbeJBUxUrK3SY8fx0Z1vH4sKNWIyZhNi1hMuhDibfOmIlqdS8sKc8zyi8NeS83xgA65
	T4vPWuKLIdPomVSYiWAavQoa0Cazg+03zdNYTWR7LpIIt8T3gHEDsuVKTi4VN/MzxzuF0/kzfG+
	r8JlULxA9tqZH7zxrXuy5omkcNENs/sQZa0UJ4CA==
X-Received: by 2002:a05:6a00:8c4:b0:8f0:6731:1975 with SMTP id d2e1a72fcca58-8f22c5729e6mr3152207b3a.14.1797616396309;
        Fri, 18 Dec 2026 09:53:16 -0800 (PST)
Received: from [192.168.50.20] (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm11600259b3a.38.2026.12.18.09.53.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:53:15 -0800 (PST)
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
Subject: Re: [BUG] sched/numa: GPF in task_numa_group after disabling
 memory tiering
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 19 Dec 2026 04:51:16 +1100
Message-Id: <179761627632.1326392.17995499648514288394.b4-reply@b4>
To: samera liu <liusamera@gmail.com>
Cc: damon@lists.linux.dev, david@kernel.org, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, mgorman@suse.de, peterz@infradead.org, 
 SJ Park <sj@kernel.org>, ying.huang@linux.alibaba.com
In-Reply-To: <CAPPqa9=dxMs-v82Ywu2aM_HOV6Ji+RH+OB4V69TH5r7BTz+T2w@mail.gmail.com>
References: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
 <20261217050948.160703-1-sj@kernel.org>
 <CAPPqa9=dxMs-v82Ywu2aM_HOV6Ji+RH+OB4V69TH5r7BTz+T2w@mail.gmail.com>
X-Mailer: b4 0.16.0

Hi Samera,

On Thu, 17 Dec 2026 19:22:59 +0800 samera liu wrote:

> I'll try to reproduce this using
> move_pages() on an unmodified upstream kernel and report back with the
> results.

I had a quick look with AI assistance and it reproduces on mainline
(b83b037f934e) in QEMU with a CPU-less slow-tier node: numa_balancing=3
until the slow-tier pages are scanned, switch to 1, move_pages() them to
DRAM, then read them.

  Oops: general protection fault, probably for non-canonical address 0xccccccccccccd2c4
  RIP: 0010:task_numa_fault+0x7f8/0xfb0

Your analysis holds here, task_numa_fault() only checks cpupid_valid() for
slow-tier nodes, so the stale access time gets used as a cpupid on DRAM.

BTW the first access after the move needs to be a read, for a write goes
through wp_page_reuse(), which resets the cpupid first.

Checking cpupid_valid() for top-tier nodes too fixes it here. Happy to
send a patch if you haven't started on one :)

Thanks,
Aveline Noir
