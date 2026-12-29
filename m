Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551559;
	b=C7PVY6CbXKSNLsYyuCor6dw5pTNBYNqcum+u6+BEB9GYuxi3f4rmt0Aj0DlJddPKG07K
	 /gJycDgUzlUeFverW0sES07Y9nYKFtb4uqpuLkFLlVAlgVKYxQuAGEfgZ9QxSdUjtvOqP
	 j8GuRJN7v2gf+VLYenLozdozy19ITuU0Hrk7ow9ubnROOcNXJz3INck0uis/VOCinjjke
	 szMfN59Fbe7d/dLBQ/b0Rc3ODwfLxGbakDpFl7AGq9XhkT+lsGqiRLvjLIKsbSJOU6RYk
	 F/yUqilsl6uKgZThbwhycyoVXdbsQshwZUY2uh96+TIRDMJYBDf9yEM+pOnj7zcW8IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=EJVmuOZoa5La2TR1a+VhvsLlG5aKLWQuiUxYuHkXIss=;
	b=bVs8DyZFeH4ocscMLvN19tNOJea+g1RMEydVHFZICnWr17f7TlGLhB+DrqDFlua0+brk
	 jNsUwHX5B69PvXSaFI6vuwKUFqKwXwwoAw+uj8WUGFll4BFNcXm1UGkC7yJ7DNZOR1qTs
	 pnGhbVCji9P9sEzeNSqU1In8WckFZZiRLZ2X+gyIiASvSX8qEPtJREK3rQHOBn2NWP6NX
	 wiVQwQXmj4D3NM7XDAWP5tIFo2ftob83pEMKvN+9bXPIglxHFXcQ9GgN+KO5VAoJRh3J/
	 fWI8ltEaRVJyGIn1KdqmbeMqtxWfrYD7opyamvwW/ehJhCI9gzwyzgKARsZywKkRftg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fRAqEZKb;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB73606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAB73606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fRAqEZKb
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab8092b33so9619342eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551558; x=1799156358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EJVmuOZoa5La2TR1a+VhvsLlG5aKLWQuiUxYuHkXIss=;
        b=fRAqEZKbTPi0xWsbJfGpFjXRKu2BajJDXCmu0TLlLC5JnWblhacvV/oekz9NsAT8T9
         Sjh+1EPWGf7ZE+/s8OSR1YkSX+rIF+CJypSPoZpyhokaWJodyKmUAuSAhOvQrShoNlUy
         wn0vriVBsXrAtXUqBAWOl218ewqIb7VmGHPgWKN3l7HSzyh6PAyiOxU3sJOPWFmxI71z
         sVE7hD7bQyDy/0y3lnYc5Ni6CDC/jid1/AM5qfR1jxxSintjfNXV1aEnGxnDG7390u7t
         gXgdLWr/9UAgc3HPofJhZHFadChqaHYHxv8Ck0eMpCkllgzMfWH2J/1LN4V5rTOoiYYx
         +LEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551558; x=1799156358;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EJVmuOZoa5La2TR1a+VhvsLlG5aKLWQuiUxYuHkXIss=;
        b=QmhLblnnxtbGRZ4wOypscW8E31yVlsi60QT2Tm7KZw+AmBqVnCYCaN7Y/9c1+5H12X
         DJkt5VbF9oxY15mX7jp5AfXYn8BShUEnhamzgBdywk/xwwXg/P0QkU+V4kHiTFE6BY1E
         BuDNil03SzFKuzM6Hp7U6qmNjDuibgQ8DIBZblN7ik8bYdQRpKE8rC8kdeQ1hjELTxz8
         yRqUtBLLUAJr5e56ZL3QbBqJ27a8QBQUqBTut7YJy+ASm+diSBzl3kCl6T5oKzPM29Er
         hEy/A/YqwQwo7JjA0GgyhW9Q5DXE9gFhd9F/x/BoH1evPGihHCz3kfIlynOYe52Uk+bR
         ArBA==
X-Forwarded-Encrypted: i=1; AL+hErEsadhmAf8hrSwXCZnZMbEqZxg6TcMvGdz7g9mX4jF4VC8IGz0tJf1ixzZXykP4AreiuVrKMvXxaashEnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEI/qhPGIDwQbQkuRufB0e9x8uzv5tfC80//+JKIUQqRNqLfhza
	7TDR3mIkFfs+/VDMKKAkAwFfwQtM75YakDXsOXN3zTkI5GACPFnj21QSMHDX5JV6x2inl5bUszr
	Qfwt3/1Y=
X-Gm-Gg: AZFdTZdADcUC6oRJn3KaIach7FlvswZOH05M7mPWr5aHW+nhaNnc+k3lMfHpA4rziNH
	tL+tS+ugZHtkNyeQQccLk+ViANYXMZB5TFjwpBD7Br1mejmaXvl1c8ij+3+napjzI9fNDChrfe6
	7LBeV+R1CfdWdVEXB+Juqa8LeH6PkWCO8XKLg6JTCtfGGWYCOekfeBAqaYbvl5e4+e7Gu5Wc9gy
	3BlibcVJO2xk+hRouB1vTsjn5kiCc0Cf7zXcgU7qn23W8GFs9jtyzHxDRH+31mc2chmIuDL1X49
	YySDTaAKe2qy7xwHs8YC6UO80x63y5rGwPHnAYAazPfETYWFHaJbD2YuyyRi9WDLxMzibhdt93q
	hUyGSLpn3/z0xQuz5JFMQkVyFWQfokRVzWqKENTyw8Gb+IAEvZfH21rTZyohD5EN+n7HWvIuv6M
	XVA1f006kt34ZCDYHVj+uHOwXl6pPvcG9xqbup2j5O4LR54Oaj1iTy326JxVtrAuhngoc822sHU
	A9Wy/GCHZ1Jm+JR7wEiryuGMXInIkFiyNXT+2x5EZ3VCUt9ptSDDRDzIu52xJLTJRcWCBGPT7HI
	rhP6a464KvsVL7TnMlPxrAxB5h9i3Pko+OF8jU3/JGLQdZX5RDGz0/AoW5JFUwQ+FoY45ZJ/DTo
	yxPOREIqsdwuIZ5l1U34D4nGsFWJdxhrW4uRIuYBAkxYWM+2/rQf0p/pTolu0+Chhx6if/YSuLL
	e64i8OhTl8K6fqP9125A==
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr32392486eec.14.1798551557581;
        Tue, 29 Dec 2026 05:39:17 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm60608043eec.25.2026.12.29.05.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:39:17 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: David Dreschner <kernel-2026@dreschner.net>
Cc: jack@suse.cz, dlemoal@kernel.org, cassel@kernel.org, 
 linux-block@vger.kernel.org, linux-ide@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261224094135.3646592-1-kernel-2026@dreschner.net>
References: <20261224094135.3646592-1-kernel-2026@dreschner.net>
Subject: Re: [PATCH] blk-mq: release driver tags of requests that were not
 dispatched
Message-Id: <179855155692.250368.12333897620368761691.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:39:16 -0700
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

On Thu, 24 Dec 2026 10:41:35 +0100, David Dreschner wrote:
> Since commit 613471549f36 ("block: Do not pull requests from the scheduler
> when we cannot dispatch them"), __blk_mq_do_dispatch_sched() allocates the
> driver tags for a whole batch. If the driver refuses the first request,
> blk_mq_dispatch_rq_list() releases only its tag. The others go to
> hctx->dispatch with their tags.
> 
> If another queue that shares the tags becomes active now, hctx_may_queue()
> allows fewer tags. If the other requests already hold that many, the
> refused request gets none, and they wait behind it. The queue stalls until
> another queue is marked as idle.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] blk-mq: release driver tags of requests that were not dispatched
      commit: b34a79b9d608b825670f608467e2ec06ce7d7303

Best regards,
-- 
Jens Axboe



