Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078401;
	b=aQ5F5HwV5TR3qwFZZV8+4IE7I8fqlZFX+6TSnPv4P/O00pbk4oFl6Si6RWy1q3cFRLtA
	 HHMud+WV2fHP0htvBb1dLE+lcioikrtBsPR9mA4kULkLka/Q3koB4iC4Kz6O+A+BW2fJe
	 rl+B0TJfRS5iNXg6XgKMx2ahx7+wCl+AJDfK8YPOWARye4MkNy8r0OHYoSUhkvbqHcFQW
	 ZPGmyOBA4I5/l1tTu3G0kQwCi6m7VS7cjx/Ht8YUT+1wuHt+HAN2l/jf8P6LvEl4tP58E
	 G9b+xSc3wPMQ8dLbplFz5kYAHp0G1gn5WzlYmTinyt7rAFIBdXhgka80SL21LZ4NQcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rctG4Ke3me+Pwuka+mMrO9oxYiqDoVdbW4dqI1rxTJI=;
	b=kW0qFSnIAYpdPoHT5DLT2vNavGuyAC3/yMZJlU/pbUcM6LoFtMxm9plhsQx/7DJDRwtQ
	 pOTtVLabb3STqtL5RaPXptMiD7iNo0FwQLe/GRcNtuocCSPR+pfpz8ugxCtkEd/WWZeFx
	 B4iRrJ2Yy9I21s5BXYTwjncZCmZH04xsqrpIfpXw4ltB5u8fJ2vDPRF8pOi3Ip09LBInX
	 Aqq2BgFgAElmaWHqakOD4qcfA+/fPSksDOkOjYtTKRNGUahgL9ZkKySCScJB/mcQU3/8O
	 YZvragSWypAtOvtorNPbb9+V3Jv6yXUt6Qihqo620dtdlqKEKH4WE15+WfIidSK1bWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b38rHPgs;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8AEC606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8AEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b38rHPgs
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so148464a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078400; x=1797683200; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rctG4Ke3me+Pwuka+mMrO9oxYiqDoVdbW4dqI1rxTJI=;
        b=b38rHPgsTSYeyIFSIK2jns6s5WR2bNV0wehvby90rJZXdmsACi23zLYFhtgASMAD+F
         MQJ2Fm06MWnoB6c8i/bcf9oqjEhdQA+DtolYh9dGKBxcfSuQ2e97CDTIQoQvvviqmElI
         G0gFflrnVhJ2rOtAbxTtlGgJFeyfAIEEbekDo+EkI7W0s37uPrxKz37TXd5Oj6pnBVgB
         NkhsInCDwDyXzHh481DN3aQynA4g4pDa/SEke3GA+/p3FLkza4HfGXG5J9JqBuSSXORU
         D1m1D5fIQN+E7jbVEMLyIj+yRBM2lsE4Dhz8YD1USmZXcRpsTnDLTALfr5lOyUimMXiw
         GtjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078400; x=1797683200;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rctG4Ke3me+Pwuka+mMrO9oxYiqDoVdbW4dqI1rxTJI=;
        b=RPRhLT+zIQu7OW/a7pAUtZ0lPDWlAP8ToZn/aLt4gjJhiaqUcrtu9XVC9Uxh396YaD
         Pgtmev/r4FyKl6jQqgcdCfB47pld221LJ0v2KIlG+WiyJA9OBVScRfFHcPLZLr83oSVF
         o2pPHWSfxqOJEv58ERwcRAE3hExXyfac1hQRslwmBBoZyWfT92TQ+YQEwm4xOFQn1Ieq
         wsXlwLF4/xhQnXDq7dQBMkjsJ4qBM5aHMUv0oGHMeBuxyQ9GBVC8Id5YWBQVQRq5eaE4
         0b9qTWDOLgOof0YbnYNnbigQbYBEmMBA8Nxe537/Qz1lpvFFdG7/wCLZH0u6u73oSr/E
         MT1w==
X-Forwarded-Encrypted: i=1; AL+hErHVouvO51jHowFynYLaY4W7MZab8QVMmsABMdyCpuJgNILHAyo931vpw4lPgM2UPgKFhdaPqbz3Ru9omq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDgc7XM0RrmQx0J/Ry4c0KmlTBgoiT+lItaW7wZ01STxxoYScQ
	URnmXXjNBunMMG04cUH+kqPBjgaliEztMwLcFk0bTOjAmx3o/Ky2RFHLik2OeQ==
X-Gm-Gg: AZFdTZfh9JOP32vLzdgAimzh1yNtrSQOgTSGUH8MLmFjkjh4VyFOF0xc/mCAnG36K/R
	2ElyBZCuoO4I87WN/tK5rAEAU07WKTCId2Ic088TpZIVyZAaQp7SDeERgyQFh6/XHmx0c4ztUUA
	rneD99UqsJ65/yIqmSC0nI5vA/1su5yyaS9slXTXaIueMwq1qND4SoMVgK7TZOWDs1AUwKvH4zO
	5qLgAPtUr/32pCp4/D4dsEsWwDna2l3nSEUB2LhVztR0RWjttNpryW6FQOsROM2ugPVbUHaxjAk
	dvP08oMaFTJSWtYYgnlojG3oOjgLw2C4VbLjqeoOyE9RfmOX1qLUhQrHgAOxr1gE71qbWnQGCSz
	QEzNVizviE8K+/4N0e82mfkHmjRzAtFR3L3EsicIvps25ej5a6oTXs46mtbYnISm9i+vkdNuwtx
	uINf7w78iYzdQDNfHU/hVCtDuAEaNfU8/YjQ6809oR9Arzk7sQq9jiD+1TWKH88qvOH20/nzrvZ
	OkJv9+5FU+MLp69IAGt11cthiv4OM0MdiTMWPpPNBA8Qa2D9zgI5cAt6LqJtJQ/rJf6Kw756GxV
	VEPLaZXf4AF/jyn0gJhinplSkunCAdx1W3GvBAmjPWIIBpml
X-Received: by 2002:a17:90b:2f4e:b0:3b3:b704:118c with SMTP id 98e67ed59e1d1-3b8ea03201amr455897a91.65.1797078400134;
        Sat, 12 Dec 2026 04:26:40 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b927fbd8sm5351647a91.1.2026.12.12.04.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:26:39 -0800 (PST)
Date: Sat, 12 Dec 2026 20:26:23 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, 
	"GUO Ren (XuanTie)" <guoren@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, 
	Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>, Chen Wang <chen.wang@linux.dev>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
	sophgo@lists.linux.dev, Alexandre Ghiti <alexghiti@rivosinc.com>, 
	Leonardo Bras <leobras@redhat.com>, Yao Zi <me@ziyao.cc>, Chen Wang <unicorn_wang@outlook.com>, 
	Xiaoguang Xing <xiaoguang.xing@sophgo.com>
Subject: Re: [PATCH v8] riscv: errata: Add C-SKY ERRATA WRITE_ONCE fixup
Message-ID: <ax080dxTYlvCgB95@inochi.infowork>
References: <20261130-write_once-v8-1-3e98413e2d4c@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-write_once-v8-1-3e98413e2d4c@kernel.org>

On Mon, Nov 30, 2026 at 01:58:35AM +0000, GUO Ren (XuanTie) wrote:
> The early version of C-SKY C910 core has a store merge buffer
> delay problem. The store merge buffer could improve the store queue
> performance by merging multi-store requests, but when there are not
> continued store requests, the prior single store request would be
> waiting in the store queue for a long time. That would cause
> significant problems for communication between multi-cores. This
> problem was found on sg2042 platform with the qspinlock lock torture
> test.
> 
> So appending a fence w.o could immediately flush the store merge
> buffer and let other cores see the write result.
> 
> This will apply the WRITE_ONCE errata to handle the non-standard
> behavior via appending a fence w.o instruction for WRITE_ONCE().
> 
> This problem is only observed on the sg2042 hardware platform: it
> takes hours of locktorture stress testing to trigger the livelock
> once, and an interrupt can break the livelock. No user space
> application has been observed to hit this problem, so there is no
> need to modify user space WRITE_ONCE(). The vDSO code runs in user
> space context as well, so its WRITE_ONCE() does not need the errata
> fence either.
> 
> Acked-by: Arnd Bergmann <arnd@arndb.de>
> Reviewed-by: Alexandre Ghiti <alexghiti@rivosinc.com>
> Reviewed-by: Leonardo Bras <leobras@redhat.com>
> Reviewed-by: Inochi Amaoto <inochiama@gmail.com>
> Tested-by: Han Gao <gaohan@iscas.ac.cn>
> Tested-by: Yao Zi <me@ziyao.cc>
> Cc: Chen Wang <unicorn_wang@outlook.com>
> Cc: Xiaoguang Xing <xiaoguang.xing@sophgo.com>
> Cc: Paul Walmsley <pjw@kernel.org>
> Cc: Drew Fustini <fustini@kernel.org>
> Co-developed-by: Han Gao <gaohan@iscas.ac.cn>
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> Reviewed-by: Drew Fustini <fustini@kernel.org>
> Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>

Hi Paul,

Gentle ping, is this patch OK for the next rc?

Regards
Inochi
