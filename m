Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048592;
	b=izvmaa+0+qCNCVkhW3M5T95k9gQ++hZRn/JgH64eGlI9DOS+rgrbezlnhc5PK2meT0YP
	 Vhf3yewPPkjD+ZpACbMc2QPE1GP6eUS7p0+0dHfkA+cRTceK+ETWj5eDNyR+t6SF13Wi5
	 B888olwcYW6ymzTaZiG2xBvLQaKTRuiJVkaLqtr68E8/gFr4tIgBpC9QdzMsDeIvGR9ZG
	 advHOXAnjKUTU+wSK6LcJCK+0XcJgwr36Xy90SNY7B8mMUQOPMOvTNiucdPQfwyhugLEg
	 0Bx6y6grv0zuKZvuTHtnN3nzfBy8CjRFvRUd4BQ0peI8iekIjQGoXhnqwzARi5p0VqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=YwhHCIMkaaHJTmZeqnluVVIWaBHxGVgr5tZk0EwSGNA=;
	b=DyocQTtBjwSNLQ9lsPKEzIy6EfgzqOmf2ZB49WDeACArCQIMozE4XbgD1vdi+SeTZs3/
	 QUHy9yTIjsBT4TktuLwyE/GcXiHjMxN+xksvvZlYMM1sG2+GD4KlWbQKzItzXFo0OT0mX
	 fXGufPfuiERdjZdO/aZSb2Duys4XgvxbSB4ZI/pD1W0MgtzJ/S0YbnfgdDlmLZkfH9mkA
	 bajTsFWJBKWk8mHPZqshaau4cXORgd/SFU4c7Xiik4f+dbl9+idKcMt85o/yRGnqcnRBD
	 HTKBxkwC/nLtho6xY4k62kggoYwJDUn1JblZLHI+gYcvHDujeYMkTjxGAWWKYZEWr2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fcx7ZgHJ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DCD606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0DCD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fcx7ZgHJ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38abd922fc3so3318011eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798048590; x=1798653390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YwhHCIMkaaHJTmZeqnluVVIWaBHxGVgr5tZk0EwSGNA=;
        b=fcx7ZgHJVbjqpkbYN3MGy9CgsHIgEebDadGkWsHV8LVBgokSRnI1ifz9/vzo4TUSi4
         Ti3CXu0Dbq2sk3YKIle+El/fIFFB8u3mdYbM9J6hvXnY+5a8x9Npp9Rb236Y0EFp9OsP
         VP9Mouvd49qTuMBhLq4n2jxWb/zbrtVb/MBKtuofcuQ27oxol2L5dD4sEL3O8GqwBCon
         Nvoop7J53NuA9reTpaYEu135XHqW6ZM75VjUV8y3W93T14Hil9mhslm0W2N82vXBFG06
         JNJt1Ec2k1O0TsSWhlfDSBJWS9rw6FeLVx6nK0KtgPVVvpCOLpUlN28M563kZK3bHGjU
         nWvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048590; x=1798653390;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YwhHCIMkaaHJTmZeqnluVVIWaBHxGVgr5tZk0EwSGNA=;
        b=nM+xou7qmMS2/sV+TzYtFX8fR4ml4L1UBfWAHpYa3SgGqhMWcSsLSrsKysK/14BQ/X
         Gzo2/w4T0eZSWgwgBLzdOOx/HB3qWQgxeJAbRUH00K3jiulh9YpsRAVrUQzZRAh+FG36
         2o0DLBrxFonNDugMGXp10JzJ41lTG82CkMmRISnZb0QnqopU7v+J+DIL2WuP3VORZDT0
         cl9OW8v6NK2+arK30OtWRgx7FOiqcl4eAjckG1PkiRa1hlbTBhOzJ2WBJVLcbvh6PitH
         /e8mBN5X9EdTO2W2/xKTF0Rh9yPf6xHvbKbjUrRqFNFVmtvy5tVNmXcchepOjMMj03Cp
         5sTQ==
X-Forwarded-Encrypted: i=1; AL+hErEDBRR4HH1Y5zRbZhbrMmzleE0FgzzhPiJaCuEvqO+rG5RT55RNA2bmBowP+ZHH8ZoIsn5+RluHeAPhCnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCkpXkgoZNvHCuQofr0h5PK5wlBBydxWxfQcJsR4hAxOiHdHti
	NzrNYBU7uqH6MN2fTb7hdxy0VRwbIPovQzXCKrbbbAbt1uFU2KV55WhELMYp6mI0YbXcwpxtpqp
	OZGcddxI=
X-Gm-Gg: AZFdTZeZO47Eo+lAXktA7jVVJ2TEJEljpb8/npkw+RGvc8md7o99W0Qyfi6e2zS/COL
	75rx8VNcLyDmcZi6gtFDTRVqpN/0J2Jl4gKesnU+G2di0rzscz5L5Q3nnsAOachabYASQNr/klN
	854Firq/aeQ7OTendA/PenTuoOfYS7fyuDTOsf9fi2W9l3ppQVLdTibgu2HfV5C+e816eV1ETH2
	6cKdDZF+Pb5LvHlOPSA+LEv+NC11XJR4O3W9AT6xnspHTo798VaMIbQSbnFNgBZOqtkIRcVgIeS
	hB7+Te750QuZ5KUuq/4mZ3g7jNdgNqwPknkVtnB54fbIhbB/rnZxUj5sbtpDMLEF5dpYH9d8/RJ
	LFbl6iZoST2V334exJ6EwNQ/w3CAnDcb/EVgA6glrFMCaUgIk8yIFlgbqLSWTUQVgdzYrYgYxNd
	rI3Ma4RaehScZNadhJIePddXk4amxoeYN/I4TT7g1iIg55ffSHdrz/XOtnBfbfE/0ZwpOhLvEbp
	w/WtVQmQMTrpHJoBCaoatFaMwjhUxQFJL6Z/8d87jP2w2UmxkzbHSV2yADtVFhr5oQzU5M+zdG7
	8eP7vQKqhsNYaIU8EfclI2vnYH81DRAh7cxt9BDvlTQmODmfnhGn4Cr+hW9AlBSeDChQJZnqgCr
	SGgwEA+ZuJQM4/V23/g8peDZX8jBUEh8divpYrFmQmtKEXI7fu6gXCw62yBlucGEBnvNsTxni
X-Received: by 2002:a05:7300:818d:b0:369:5583:bf4c with SMTP id 5a478bee46e88-38b278fca2fmr9834004eec.28.1798048589802;
        Wed, 23 Dec 2026 09:56:29 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm19265957eec.15.2026.12.23.09.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:56:28 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Caleb Sander Mateos <csander@purestorage.com>
Cc: Christoph Hellwig <hch@infradead.org>, Keith Busch <kbusch@kernel.org>, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261121042743.1139584-1-csander@purestorage.com>
References: <20261121042743.1139584-1-csander@purestorage.com>
Subject: Re: [PATCH v2] block/t10-pi: deduplicate
 blk_reftag_remap_{prepare,complete}()
Message-Id: <179804858837.44522.11773792002448329245.b4-ty@b4>
Date: Wed, 23 Dec 2026 10:56:28 -0700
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


On Fri, 20 Nov 2026 21:27:42 -0700, Caleb Sander Mateos wrote:
> blk_set_{t10,ext}_map_ref() and blk_set_{t10,ext}_unmap_ref() are
> identical except that one updates the PI ref tag from virt to ref_tag
> and the other does the opposite. And since blk_reftag_remap_prepare()
> and blk_reftag_remap_complete() just dispatch to the corresponding
> map/unmap functions based on the PI tuple format, they too are identical
> except for the ref tag update direction.
> 
> [...]

Applied, thanks!

[1/1] block/t10-pi: deduplicate blk_reftag_remap_{prepare,complete}()
      commit: 922c671f6e6763b954ad6953f0bd6a5c4f1ebe0b

Best regards,
-- 
Jens Axboe



