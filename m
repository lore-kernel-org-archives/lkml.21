Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797744157;
	b=XaqsBrlqYhUSvWLCU0ppJ4GSy5BbA2rWgf+3tSKrKe3VHRFZF03h7nPNWKBiTXa4bXDn
	 t0prYZcqTf+r5/ml/3qtV8+ji6R29t59qxUSpcpHbStrUnfAxt4xbROjS94xbiWqAHmPw
	 vtuabfZwCauGV+deLIXoxpU1QrNGuxAHQCJCbp2mVc/izwI3BfjWYzYbfeC0SkkTh3mIA
	 YiDUocmlg0NFB2Y3YZtfpOOIcdjSnXI9tavA4pEHLI7bfNzmImQ4gg0NzAmYn7pqNmrVK
	 hm2MMY8KBUtThxnuXJnPIBZM7Z5UgcvHMVApLTYRZYSZyNL+I5j5yDc2Ee/Vu2oNSmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797744157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8gjPBRe8wCrZHttPAlqc+UDLl6iaW44CkXDITPQCZPQ=;
	b=0YeIc8KCn8RSfK8D+m1MsYcPdEEsXpfGLi5Hnej4KzEoOAb5CO9Hj9fpvBE+/SOolaxv
	 Tc3eI2ZZQzTnzmfGaaTf0UVhWG0fCprLVDOA+kDvMl/WYGhFeWgrDz0UrDy2t6tlt7GAD
	 z2v/w8iLVEca2wU6DcXDkbkkMBARdYsPU7Gky53EzaMzQAL7bqBrK2J1rW1e/EMCC62b1
	 /le7GhvplNwFUY/pIYP4lWpd9k6lytHxb7LyskICJbSKwe6xVC8AqwS3IbYct0VRNK8AL
	 l1J4+JXciNVDEMVJ5+dyvuZVYn8ThmNSq4PeMsk8XE7u3IBIOXhTYIhH+NZxIDCLnWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynVNVz+s;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BA6606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynVNVz+s
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa42d64daso1104945eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797744156; x=1798348956; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8gjPBRe8wCrZHttPAlqc+UDLl6iaW44CkXDITPQCZPQ=;
        b=ynVNVz+sZ6Q6sUJ1exOyQlwQOaESjN+4j0wVAAwnXRoD4TONBGRoMI83uWo2lhO/df
         9UV6uTnKWXaMUlQEfsJAQSl+2XdrGz8feYenPcwcSrMthJeoeismF961RSdtvu49ldxs
         MqdNfg3Y1dEq9rpzLPvyM8IvsDjsrcIPnwMAbJuYEfrupujCnKmAopPbwqIPCeexofd1
         qNegh67vyAwyGaWn+wjCHC67ozOVX/oanv1tA4PmRICNNPxbbM4m6X8qPQeW4MjKThf4
         AkJSsKAvAxPtocJpO7zOkh/QCt6Y5qQyn6Bmtm4LR6cMRfdUMiNiiIqx5zjeJZUithwI
         vYPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797744156; x=1798348956;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8gjPBRe8wCrZHttPAlqc+UDLl6iaW44CkXDITPQCZPQ=;
        b=zdOpHtwFnRR200LycK25qjnrAenC/osDtDh7nd3yh/bsRQJp0TinvcCJZdyL7QU8D0
         QOzmIRx0ZI9PnSQECj0rKFgHQS0HWX8z4iz+jRVfUieIyNnTBIrYieXSkVzhHXHSIHHQ
         Jqozt8lx4Q7a+RFk4BLrVDBXZHR51S5ir4VEirHZ114ZSEGxqWEmVBRmcE4LOHA/4+5G
         ET0A7j/R+0bN4YGDAoTiVJf+rWc7mEPuYWBf4uKr2eeqolVkOCOmhJfDnqr9b6nxt2pr
         CffTNVpuY9GDsWNv+UP7PT7d4cftekKRTVZz5yuxqKCMF0JqX2gYWUHHHXB+FNlFBWT7
         4yTw==
X-Forwarded-Encrypted: i=1; AL+hErGb4e59G3Y7GMy1kr3O/dEGum0xF07kq+eaSrEYlvtnA2Mj0aZv5KJHyxKYsrUv3Rn2UFq/AkPxstRRFjU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuxy0MKHm2juAwUCveKVHhXDb0qsx4Ua/2rGDXdi80/NuWjEkZ
	u65mPkNPfXRg+39Ycpw5pLlby8won8eXLbmMR5kEOUSv1WuG6G5gfTr8
X-Gm-Gg: AZFdTZeDBeWXra5BMPNIcPhh9c0AZ10lCJG9eXWJDbO9DAtAa7sVIQ4g/dmAKFyFs1t
	pe4lzcRTcyoGgZ3+WWlgeHxzEUiR8bSDxGJZo13FDggQBG8f9l4konENCfe0Ew2B4cF7TGsn4/O
	KqFvKiXS1FCP/2UATDNsXS1AHShQRzmMosGSVkFnpE+cOy/zKKcLTx3m4j2WVoKslMBSanXVAXy
	jvA/01TZJ+Gk7OaNLju/gbXqhr5klGg/1JpcixSr0cJzyO+2f87BUII8jcWdi0swntr/VmxkqUP
	brnGXKkD9bNuSH7IP9efPtLDhwkxUaG3631uOdBDRd+5f/LOd3/f5+ESdHI27ePzFlArZLfekOA
	wf8SBZ99WeW6p2hpPUh/P6bhV5khwjndCOBgEzMYrNdDT3JqIaEPXLQrdMTS5Af4ycSUz7E02TK
	lnzpuK29KBrCHHRzJRfuZjKhCdPqheUzPMQmq0wgTJsQu7NEwgo2ylnTe1lOyO4EPc10LpjEaeq
	s09OH6qv0WBj6o/OBSM87AHOnMBjRVsGtziEbsXd0D5vynesy8DgsOn8fPc1x8cykHkdOYkQ1Dr
	9xjB5ZjQKfvnL+QsA9MvgzkFT5t2GCrt+U3qJgeIujL9yZc8tWqdXpY0Z04PZ6K2ZW0zPQV7QxB
	gE724lduSYwfPyheyPg==
X-Received: by 2002:a05:7022:b141:20b0:1b6:195b:e76d with SMTP id a92af1059eb24-1c1c351b8dbmr3445468c88.22.1797744155649;
        Sat, 19 Dec 2026 21:22:35 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6d70:29a5:31e2:f246])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm11776515c88.15.2026.12.19.21.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:22:35 -0800 (PST)
Date: Sat, 19 Dec 2026 21:22:32 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Li Ruijian <li.richking@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Ian Rogers <irogers@google.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] fixp-arith: Keep the 16-bit negative peak in range
Message-ID: <aydmABAwObztrEK-@google.com>
References: <20261217034640.4138679-1-li.richking@gmail.com>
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
In-Reply-To: <20261217034640.4138679-1-li.richking@gmail.com>

On Thu, Dec 17, 2026 at 11:46:40AM +0800, Li Ruijian wrote:
> fixp_sin32() returns values in [-0x7fffffff, 0x7fffffff], where every
> non-zero entry in sin_table[] has non-zero low 16 bits. Using an
> arithmetic right shift by 16 rounds negative values toward negative
> infinity, biasing all non-zero negative angles by -1 and pushing
> fixp_sin16(-90) and fixp_cos16(180) to -32768, outside the documented
> [-0x7fff, 0x7fff] range.
> 
> Beyond breaking the documented symmetry, returning -32768 causes 16-bit
> signed overflow in callers that negate or scale full-scale forces, such
> as ff-memless and hidpp_ff_upload_effect() in hid-logitech-hidpp (where
> (-32768 * -32768) >> 15 produces 0x8000 and wraps to -32768 in s16).
> 
> Use signed division by 0x10000 instead of a right shift so truncation
> toward zero keeps fixp_sin16() and fixp_cos16() symmetric within
> [-0x7fff, 0x7fff] without pulling in <linux/minmax.h>.
> 
> Claude and Codex helped prepare the v2 update, verify the angle table
> outputs, and draft this description.
> 
> Fixes: 559addc25b00 ("[media] fixp-arith: replace sin/cos table by a better precision one")
> Link: https://lore.kernel.org/all/20261119170443.1513294-1-irogers@google.com/
> Signed-off-by: Li Ruijian <li.richking@gmail.com>

Applied, thank you.

-- 
Dmitry
