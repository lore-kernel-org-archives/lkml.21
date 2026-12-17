Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542381;
	b=Nez1rPFBpV8hjegjnp4gIKVulxGZcEwQhM75HXjAMedNkFzlSQlGMlbetkrRw57YDMza
	 L03QcjZylALRy3H7jJ4KEe5+YFxzCnHYO5GewaNcMSrzmOaveBWhSNA0kcAqXmavUxfBH
	 bm/H1tOKPLyPkqGqzvVMNx8zN98+kSULD0rHgZVqwIIZd/nvyqgl9QBSZ4s2f8xHdEAqZ
	 MJsJgdGAOQMUfsHOsn57saS89smd85l9w+ZA2Ikh9xNVvaVXFOh1Kwvk0wqFYzY/GMB3+
	 XcRE1ZaPo2FzEiaBR4gSqG9LfuK8YediUL/+SUgR85KG78qhFLMJ3L+zbdSlT6nik5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=hg1AQig7KwiRcDST7LktR8JKKXCkw8DcaWH1Bp0GkN8=;
	b=L4yJZVpdkAV9Y626pTTRFWeoT14P9gnVyr1qE0M3l0IWpKwxe8X5SBNu3rTyR1B2Qz4N
	 +O8YBJq0QynrjLSmpg5FZBNTkN1dgPk3emaUFa5k2/a1vZKU8ee0+3phVfgdq9+e4VZ2l
	 WNiUiGZfBAuKS3dRL3Egs1yDm+2RBgF0gLf8M7+h4OpOphqkBRtLerLvXvzsyCMEqjaW8
	 IJek7qWJpGceIH1val0JTc99iz2Q5El7qqzkx5xk6WFMiruW0/oYcCav9SyiudX6GFGEn
	 Br30epyLtbRVQHGA+P9o6TokX2NH2UonyGP0b9AKjwbhM9EJIOkh65l0ylnXqdBvZcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CxD2IoGG;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F91606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F91606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CxD2IoGG
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso1802140eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797542380; x=1798147180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hg1AQig7KwiRcDST7LktR8JKKXCkw8DcaWH1Bp0GkN8=;
        b=CxD2IoGGPcRJKNtJsmBmwMMk8ro9O/DWL3qVcvNyfninrZU3xYRdKohHAZUiq64M91
         8i7nTmemi/5gRSL5v/TiNswjkNByEJqpiBBEWoXFQ4Qw08TQOhzvgV7fiWaracqDDxre
         xPqcApVP8XGn1/+ZSPCTqNTBM+1cy8q3mW7UoFGNR8t9XpqSIdB7arhHa59qa4otzlVj
         lQ7HWLtL+5Xhku5f/+6+Gd8ohEkJ3LGbaVAxIiihrmT9MMZVVscBLkAGe/JmOJ/y24Ut
         Bist4mZwC9FiL1WHQKoyAwyYF8NR3QApqjqksElTenWc0Ias2rZTwelVb4eGU+73LV3U
         pkbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542380; x=1798147180;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hg1AQig7KwiRcDST7LktR8JKKXCkw8DcaWH1Bp0GkN8=;
        b=xwLaFPCy0X8dZ9/aomZ5zLuB48ppIV4kInkDdPgfk8CidToFa7cSWmba52/Nw2qups
         qvCNTc24kyz08T4jXcW7UC2bu4HGrnoeh1lYYskg+p4fCqK+dKiY1aRR6nc/AOrNsSqa
         P5osDhnM42RvhrJWCD/Ibg4f6lJ9m7ud/EVd/FDV+m/Q1RjBjtQSi4uBflURbxj+LFro
         iZkhVF61VcWUWieJtBpV2BWnhlAs2kTm9MMcB02WqxxRIMhVpjSIhMtpoLzEBdkwgxga
         8fJyRKsYgujIqjjq1jVit3rx5PN+c6ubalSqZPNf4xzEqsN7hr3RCyUFmq9p2SSr4Osc
         HF0w==
X-Forwarded-Encrypted: i=1; AL+hErH3/M8vs+pHhBRqmnv8P4YsAH7je+dhTlaPE9GvVfkxfGzcYKOEv4H2q50y0vJy5R4xLrOkHgibzD1BlJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWH/Rhqd9SJ/akaM3f3j6SG9SW+Ml272i/kyhTKFqQ+6UVfaxR
	Q+qfDMo3RmTSZpLM8W1ARGk2sbEACChv7Iea2RJ8424l7lfCPjHlDKYWeztlJbW7FpA=
X-Gm-Gg: AZFdTZd+tDVXXyPvXb81A8AXGYewWXhIHWfFhz4AivvjNCG1IGRg9bIHBjmhb6mG31b
	eC2ZYvnMJQL71wwSA6deJhJwADuIzpvC1wUrgzidiD76IqwacygmOFAMtI/fBNp8EEXFDLMjRww
	n0YRu+pJIa8BZSWXy13gOTTofBfwI1ohGgST+IfLGFr2q4GkOKh0Xl912LM+Yr8n7srHjRzVjHY
	Ia0iJTECadKGdH+BxVqEOtR0Kkb+jOBAZ9/ARWl+FSZbRVFNxEAVhNSVVvfwM8MRLVBT+/Edh4L
	F1VEDkqNcncSNAWiEoB3w8UJdDkwq4q9lqoqL1ZozmuBZIL2xY3y1nuGB4m520eFN0D8WrV7fN9
	ipTmgl/S069DL85v/4kPIYaR98Tm8w6w9SeZw7ikMFOQx7CSyiIAfYZh+FHu/lTBmwkI5Tfbgr0
	mUqMujNm/yDXI+kiZd4UjcoT/xOBY185KmQAnJ1nlejPcj/5lNeK9RbKeu+DGEKNOhA2QPKSaVe
	3lMNTjnsxJgv6x0cXH/xXSG8jaxB4ctiLNJtsJyspLL7wPSt1XhjB6cnFzAnzuq+yWQrMJqqXin
	s+Pjdp/ejdt39dRMAj39he+CsBZXjA24tN5Xe3MJrdPaXlUZwPpL7fSz04fzt1Ygm6wrPdi64zm
	oZsOa37RCuT2MD4XxC3b62JK0rS3974dtLTcTpDL4mTGDmjWga7LzAD7w8olrxwe8Ioz+OA==
X-Received: by 2002:a05:7300:7b91:b0:386:b0f2:fb1a with SMTP id 5a478bee46e88-38a725d196bmr3847951eec.18.1797542379759;
        Thu, 17 Dec 2026 13:19:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm25110788eec.24.2026.12.17.13.19.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:19:39 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Christian Brauner <brauner@kernel.org>, Josef Bacik <josef@bacik.io>, 
 Daan De Meyer <daan@amutable.com>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nbd@other.debian.org, Christoph Hellwig <hch@infradead.org>, 
 Bart Van Assche <bvanassche@acm.org>, 
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, stable@vger.kernel.org, 
 Josef Bacik <josef@bacik.io>
In-Reply-To: <20261217-b4-loop-nbd-stale-partitions-v5-1-705fe1209499@amutable.com>
References: <20261217-b4-loop-nbd-stale-partitions-v5-1-705fe1209499@amutable.com>
Subject: Re: [PATCH v5] nbd: drop stale partitions on NBD_CLEAR_SOCK
Message-Id: <179754237880.554961.4428685696827078825.b4-ty@b4>
Date: Thu, 17 Dec 2026 14:19:38 -0700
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

On Thu, 17 Dec 2026 20:51:54 +0100, Daan De Meyer wrote:
> Commit 267ec4d7223a ("loop: fix partition scan race between udev and
> loop_reread_partitions()") stopped disk_force_media_change() from
> setting GD_NEED_PART_SCAN. Besides requesting a rescan, that bit was what
> removed stale partitions on the next open, as bdev_disk_changed() drops
> all partitions before it consults disk_has_partscan().
> 
> nbd_clear_sock_ioctl() relied on that. It zeroes the capacity through
> nbd_bdev_reset(), but no longer sets GD_NEED_PART_SCAN. With a nonzero
> max_part this doesn't matter, as nbd_open() sets the bit for a
> disconnected device and the next open drops the partitions. With
> max_part=0 nothing sets it, so the partitions of the disconnected device
> are never removed, even though nbd does not set GENHD_FL_NO_PART and
> partitions can therefore still be added with BLKPG.
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] nbd: drop stale partitions on NBD_CLEAR_SOCK
      commit: 56f24bbe55588523abf8f05a69570a1d6cc2e9b5

Best regards,
-- 
Jens Axboe



