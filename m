Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997178;
	b=Qjzpk2cUcIOLLf5U3gW+NxRNhKIDnSdML7Qca1PetWlg9K48RFeJY2JDsb2rR03shcbd
	 lWg5A+XUeL2RdXyHLnmv9Z1NGGJ1huO4EDvs4KP6B9sml0EmGsQ8lfFD6CKjQU27I3kIc
	 7HdNlqJJz5GcTNgUoYKitpTM3eUxM1G2zg15CiMJNjnO3UJadoMb2TLBnRGgTdNGoZsrj
	 bKtVnJvKbSPMMKe4jlfDApy5/3f4RwVavbct+bk/qXEDP1cka2okbWR36yGk3hlcXbOrd
	 4Bf5cEh8PfM2OR/vfmjfLW5lRyXm0yYagzbKGRZ0FEwjBvqGRJgxh+KPcmxtiqSqE5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=QK1aMlT3kg2yt6v/Hw3UTQU6OnyEUxjolMq2TNjEEDo=;
	b=zr4gfOJnxl5PyVasRz49OgeH+jqlCCsKC2kqnivwaoT8/izSh/ox5tSkphMa0rtQsdp6
	 YQquQVaVIUX8p4rDIMK56NzYDvHU2He6l7eILHtOE7/GyFDeEk1syzqxPtFd+FO2DrS5z
	 AgAORF0/I5wfEDkv37a7hEFP0UQRJ703VQxknjbnoScreVr+0Q6u8ZpfTJgiBh++M1vk8
	 Le4lCvPmhFBQE4LHtFxXwHCPfYRb2aZZSlsJmnzB0dq3KK/wAWcIBhltDCq/z4Og7twA+
	 jXYw7Rioofe+k4/2XcO2DnCnM4hVgxc9l1ICMtntNnzqVYyEHnAZ+mbhrEvsLsVwdQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=G2EbY0Gn;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73DD606A338
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C73DD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=G2EbY0Gn
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1c00498b961so2369003c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797997177; x=1798601977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QK1aMlT3kg2yt6v/Hw3UTQU6OnyEUxjolMq2TNjEEDo=;
        b=G2EbY0Gn9dpS/0Fwo9xHpJPhJBa//uwq8YnKUVc9bPq6Ma020xOhGFJt4l5n6GL3qt
         QJuyZDjqkjDFnjYsfnlCbCXg2qhxe5YQx7MQlrFVz2ZaB372k+lEC4iTt9+TpcjXZCtm
         cp0v5w1oAxrF1x5YJ4ry4sK0awpL7QGKy7Q7d84R69Y3LBMhzyaT12W5kRTS86XLVl+d
         FOMXxcuMAZG3KhNhXuXB/0x5QSOKr0EogavzQj82hZ7w0WbbYKGuS/xh78graqROQkx/
         uBPTAFf3PcDX3DAvy1vlk54BE1m9H0vEg4fsvBCqVWHecjcopQxG1MMSC9ewCUpyU72H
         5OOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997177; x=1798601977;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QK1aMlT3kg2yt6v/Hw3UTQU6OnyEUxjolMq2TNjEEDo=;
        b=Y68sMHrC7IKOyvadL3W42PO1BAxxUJ7pdqtdJxEs5z359u0rRZ4AhANWhET4+2ZK8I
         HbIh9p+ovpmCd2EI+4X1G7ycNMLoCNv9c1qadaTz+S9WW/nHvM16Rc1LFT9+plb8nL/Y
         RPor9btilbv5DTg3gTv3ts2/HMB1tQM7Vf4hgtylHnoU7QjN1P7gybKQ/0fjCbizn5HR
         Wgt3gdP0EYFVt0YJeyx0aums5P6uRmkYDbgWjs0HfjU3awfwCR/2IqG82OrNcBb3Uk4R
         aIIgng5e+4krZWgtspye+8CdIDMuU7BA28fNNkJTNdIbDwozfI0xsAvbKEmdeWs7fSFr
         R2sg==
X-Forwarded-Encrypted: i=1; AL+hErEei0iyQzUDEgErpHu3IxgB37vLU8CrHsLl4dGRGWT9iqY2lABFvxpNmtFMcLVuZbGcYwvD46vcsQk3ilU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8d/ypEGYeYq8WZhH+Qh2M9UHxdDdFya3N7AUop/GfbjYpvXqK
	dl5YBkwFZMlCr+qIvc7p/2n0IO0qfmPxmeABJ/pea56GU33IUCSjgfoFfIEdqgO9sT0=
X-Gm-Gg: AZFdTZfINwPXy0ZGleR/loRArahV6foKl8hNn9z+Si3ZoQoTN56Q3oICkaKA/0w4j+H
	UTpOXDVeMQxY/JSQ2MvcZHnp/p7ag7uLazvEkD2kkxGUE10jNJZdBzkkdSDTJTh3qo84rHkbcpE
	6GetuX3lvdpNCDamO6uSb00dnU1m14ka9vuabHC84I2Z7Q+/CuiDFxaRLTW7QFTdMpP8p8JQ193
	eahr2C61e67Ra66rnizpR19S2WwcH91AlQyUMSTjewjR3sMuyM+kX7aQmrcbjqwzvzU46sxESHX
	6AC8QDYdSvzmkqArNcaaBXrwbnEYFcuuPGA5k7bD5tNTWu5gaZtEkbp47EPgGqEzSu+cdK5HO6p
	NnXjfQGDl9SG+7M85pUCzMLgJ8ZKImfagP2ilxmxqPs1TAlZfvUPBNkmqzLSefR77GA/yH9ODkP
	5vSvt1qKivfBwrwQTxIUtS0xl/pqWH/se23ohcId5PgZbXsZ9Ik/Qmf5koBA+6eWCWacHH47Hrn
	f0Q24VHrRf9zIK8Udvm4NnKjjNa/NCPcZ6NWKizTIxCy9SrWUkff9tOfl4ujPRmCDE+MavRYUpp
	Kb8q7lJ3fobHL5jiUbTHeHv4PGRt8u+KcbtvfKLLkoiQg7CQO5GRUXEun/Pmizb2eMde+1l/9cU
	WHZRCEacwFXMWeGPA0VyLMTD8VitmZAhgF7bqKoSKLn/r/k1RdNGq9t/rStXqcZ9aRUYhFI/U
X-Received: by 2002:a05:701a:6990:20b0:1b6:21e8:bb7 with SMTP id a92af1059eb24-1c9b93e26f0mr3930275c88.26.1797997176891;
        Tue, 22 Dec 2026 19:39:36 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm40366790c88.10.2026.12.22.19.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:39:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Xing Ma <maxing.lan@bytedance.com>
Cc: Christoph Hellwig <hch@lst.de>, Yu Kuai <yukuai@fygo.io>, 
 Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>, 
 Jan Kara <jack@suse.cz>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261222112038.1308046-1-maxing.lan@bytedance.com>
References: <20261222112038.1308046-1-maxing.lan@bytedance.com>
Subject: Re: [PATCH v2] blk-wbt: cap wb_recent_wait() boost to wb_normal
 under close_io()
Message-Id: <179799717606.12294.8215050949325263062.b4-ty@b4>
Date: Tue, 22 Dec 2026 20:39:36 -0700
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

On Tue, 22 Dec 2026 11:20:38 +0800, Xing Ma wrote:
> In get_limit(), wb_recent_wait() currently shares the REQ_HIPRIO branch
> and unconditionally raises the writeback depth limit to max_depth.
> Under sustained buffered writes, foreground writers regularly sleep in
> balance_dirty_pages(), keeping wb_recent_wait() (last_bdp_sleep + HZ)
> true almost continuously.
> 
> When recent read activity is present (close_io(), within 100ms of a
> read bio submission or completion), non-REQ_HIPRIO buffered writeback
> therefore bypasses close_io() and receives max_depth (~2x wb_normal and
> 4x wb_background) whenever max_depth > 2 -- for default_depth=16 and
> blk_queue_depth() == 1023, that is 767 vs 384 at step -6, 31 vs 16 at
> step -1, 16 vs 8 at step 0, 8 vs 4 at step 1, and 4 vs 2 at step 2.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] blk-wbt: cap wb_recent_wait() boost to wb_normal under close_io()
      commit: e592f40751d7928595536dbb3afb7af13b9f3596

Best regards,
-- 
Jens Axboe



