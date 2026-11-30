Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075011;
	b=pT5SmBItzskoooWiKtouxE0e8D6WX9mgICGU5HTLkS498q2X6eV6nL0AwbzN9+WKv3D+
	 ilqI8sLPrMlb6QrI8eIT5AQllj/+BQ3BrJSVlPngMUDqU8Vt4Nii6L3drwUH2wRsobxGS
	 +b9N4HJOs5727Vgcawrl3+Yv6BfXQOyTNtdRBDjcIkYGzdZSCPGL75fWnO6h9ldMjlDNw
	 4cKTuUMgEk1yIZWkciGRuukdy3TEgYYfcM0dDMFymQm3rF7MahBMpff6H8MXRgbAwwxGZ
	 CVVCOEJ7PA1ye3wapEQosIXrnV0qhIy81Ma/sdpJ+tFcQ14SkNUp4Ruo3YNX3/a6yYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=lACp9EnxuJSS4LpCp5NQVS0hxXEh6GFRAjqYopf7G30=;
	b=GYbhJP8kRRmpvAnbzlHXI10qq89LBJqPREtcRkq8/av8jaDtgyZClyQkeB1gTGyW2b4I
	 TSgs2aVQJgGJQYWG5rpFugJYLJV9yzvJowW2bNHGsacYVdkCcTUV3VPar+8RSfX5gWl88
	 fnNwnre3DNztcFan2BPbSIO52ai9VaJgNaduOO9C84NK+iS4CRuuCsxJq1MQXGF8fXRqJ
	 MiCgiv1NdJ22S5TmeoF2FR6DkOH+EZWRUzIRqucu5io5MNfEj3SKQ0uHmEOua3VEZUK0N
	 nQl+q8w6yIpqwX8N99fblqAUp+5ye0u9/suVH1rvgbs62h0QrYF0Zg6tROmTMPe3vAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="I5/FKsJT";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E7E606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E7E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=I5/FKsJT
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so3674423a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796075010; x=1796679810; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lACp9EnxuJSS4LpCp5NQVS0hxXEh6GFRAjqYopf7G30=;
        b=I5/FKsJTSx3chGPiL7zQEoQa8kEBriZaqX8v/cP7rBgJKs4WWh/t8i+e7GEPjjOoD2
         OV7puou+QbEZ/W5VqO9V35VtfU5l3inftj49DnO0wjUyiIenfDtVs+VXHJHAAu57HqaP
         YxlVuMbOePJxLZyYUMeBHhfTwEJpzuFwGQIIPBGWJpOxgTXFOuBFdqXppy2Z9hsf/+r0
         XD1lmQ7DdZy+hJE9ncSoNFnJUPTqd0pnxPocGwQraA5fYV17N1iJijd/sDJn5EThtANT
         53AfQuSPU1DRDix4Q7O+NSPdR79gkyaE6w5F8H1bnjiQU9y64QS6z2569HTKdb2+iuwH
         tMdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075010; x=1796679810;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lACp9EnxuJSS4LpCp5NQVS0hxXEh6GFRAjqYopf7G30=;
        b=KNpqlaurEoel6ssIITJezZdKELolZT9fgb8W5/3CPlVarLQPHb0CYP29ZEvFyiGWSj
         +9+TspBcWM32UBBmQ2ZfgNzZChctvJVwYf/7jsY/4knw9+XHE5Gn3ZXNw+3xpSbSkgmG
         irMjj/pzOrHp7vz6B8K5JiL/QRdXX7URCfXoIDOYAvqBL9cXyV+YMP+tUsy3stJfVWgM
         Yzxj6vmWRprigbw8y8WAtnT7yRjVcJMEZUtpN9bvQ/ea0iovPB1Ma11Hm5qqRIjRSbCm
         IQ4av2w+jriTDWhva8DuHbUyNdZvRLCgIyx8ovTib9ZXAg92Pk7C+LyMHyVYLZOjayDT
         hS+A==
X-Forwarded-Encrypted: i=1; AL+hErFDJqZUX7nTx5sRSi3CPrf99z6McNtdQpUtTLQwl4kSMbdDwTyoPRqHZllRY8yEr1WVicrUABcy78ZnQw4=@vger.kernel.org
X-Gm-Message-State: APuU4Z82pL+d/iukTjwey5FF7XqVDiI791ij0o02v+iFLskietJMDkIH
	GDZvOhV3Y02ZIIgVEcK0PO5IkaTqeHTHKZYq/5TGWe0hG2ZZKKSdU4eewejoczRmmgM=
X-Gm-Gg: AZFdTZe+3pLVP5nJPkU/N2rO0sl/xxAmLoPzxPg6K4fN1E2eEZK0OAx7MFPpYPlUP8B
	RakPOmM+hhimWWLD2GXik1cnlmLJMh7a9mu8toHAb/u8CX7NZJaQ8PMVsbeQ3+eIHp5ATX55izL
	ujirrIVz0a4bU4wq/j4x7mqSoA5eWMITusxr7xBmZBieQoyO1d6qrjgjdzbNnegELXtq5fM5rO3
	doWP28uBHFWvT20ppHymZdESlIaA2Sg8iZxikcfrRoSIQa40/j2/vuxcrJpWhlK8JS/jzPTAZGt
	jIQTYikgCuivoNk3+XL1TcpS0XIyrk9zCz9vwiMnKM9dF9Qa37Mgmd0XQ31Wus5IZdxFq0wyCrj
	wAZ2kHlGO0TcfLltx5BltNFj8ptbb9Xn8a9Ai4z34avX141kzmRFoYYDDmYqXYmg3xYUiI2/X7V
	TqxBgs6x51pPWcRwSyHwLaS9cGqj/96H8poA7ufCIkUGWEoXB4F5BLWjU1XBR4Qni9IiQ1aA/Fy
	BopMVho3T29AXMY0MBQYEnSeKcpbtpjwKl1MPGCJNSm4q1DmxF/hQw+vSTWDDDrwJyVOQOZZMt2
	EYFwlVsGdmj1XxCmRwkjOFnbwLv4JkJ06O0nhoYvkxzGv1L1JQsDgD76pQ+EDoaANhgBoXshfmX
	0FgobmlK/Ve4im4FCs6gTq43zEfOE8dS0UwkzKyizCvJjDJyv
X-Received: by 2002:a17:90b:3890:b0:3aa:548f:eb77 with SMTP id 98e67ed59e1d1-3b41c97deecmr35812359a91.56.1796075010048;
        Mon, 30 Nov 2026 13:43:30 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm57005095a91.16.2026.11.30.13.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:43:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>
Cc: Ming Lei <ming.lei@redhat.com>, Surabhi Gogte <sgogte@purestorage.com>, 
 Hannes Reinecke <hare@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Aaron Tomlin <atomlin@atomlin.com>, Maurizio Lombardi <mlombard@redhat.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 linux-block@vger.kernel.org, linux-nvme@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261103-nvme-fabrics-isolcpu-v2-1-95ec70d58254@suse.de>
References: <20261103-nvme-fabrics-isolcpu-v2-1-95ec70d58254@suse.de>
Subject: Re: [PATCH v2] blk-mq: use a housekeeping CPU for passthrough
 requests on isolated hctxs
Message-Id: <179607500864.43895.235459508957592030.b4-ty@b4>
Date: Mon, 30 Nov 2026 14:43:28 -0700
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
X-Mailer: b4 0.15.2


On Tue, 03 Nov 2026 15:57:22 +0100, Daniel Wagner wrote:
> blk_mq_alloc_request_hctx uses the first online CPU in hctx->cpumask to
> select the software context for a request.
> 
> Since commit a46c27026da1 ("blk-mq: don't schedule block kworker on
> isolated CPUs"), hctx->cpumask excludes isolated CPUs. If a hardware
> context is mapped only to isolated CPUs, the mask is empty and
> blk_mq_alloc_request_hctx fails with -EXDEV.
> 
> [...]

Applied, thanks!

[1/1] blk-mq: use a housekeeping CPU for passthrough requests on isolated hctxs
      commit: 38f76ad44f86d3d70262ebb2777eac459808638b

Best regards,
-- 
Jens Axboe



