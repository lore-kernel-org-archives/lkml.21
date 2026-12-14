Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281795;
	b=ADHlBKdNucce8S1VqVZow3iltU3P3I3OVxtQLoApCVwtfeA2gKgSbXq/+mh+W4WBHS9u
	 RzDJK4bo+GtI4zeInAWgOZsfDk7RTa/ZG34PhpSgmYvTy3InrzOEAKJS8/6ia7pH3mMw1
	 OMr19HQD1IIxPi+d/I9CK4eJKhnkiyU6OCXwwtszr6VgMYUS4pcgNIqSkuvwBFcpSS8yw
	 97TJH4uTcWwuUbFj1JEXRo4pF2mMomkLvpWzvB9clfGaC9+AZwn4AZ/JpCePWlqpA7fvD
	 xm9rm7NvoOzwbPYUCivXD30LD+TNwZRdENdF4ak+gCzdlEJRzjozGtqkAinYn/WvWWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XkbeacOAWc1AFSp5b0casAhCvG+NpbVnrv6k1B32L8k=;
	b=YW8Fm+RYftX4wN4IHWK5q6VAGMxs4n0DwhM2NIJm2OyzfE8MnkT3/OlcQyF1NYdnu3/u
	 0vm6VWSHa8M8gWSvQJ9/uQYJQZ3/t7OW780POxLGSyZnEHe0Nhj5pXFp6lnbEZdpTXAgJ
	 Yu5AjrYyywYWU8OJUczdwfhIXyUF+5b7kQ1vExoxGyUFvHcsRb5bFizW03tYMjiI9dPvA
	 QQee01B8WsMjk6DH62030ezmwHefzlS8cz9cFCaAPfRRrhtkzPQz5SQu3IkW4cOIwkiRl
	 znNn36xOpl1kxFcU9/DYbSbb8u4oNTt4ADApSIh2MceoB7tGgac1ZQwNboQv2za1nfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3EAuxBj;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C23606A322
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09C23606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3EAuxBj
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd84544573so517035e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281793; x=1797886593; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XkbeacOAWc1AFSp5b0casAhCvG+NpbVnrv6k1B32L8k=;
        b=X3EAuxBjDuTCMUF1UmsYQx6zBGBoBrVPX7OZ0mi7hCIZo6TruI0Qo4SIMKz2Rsq72j
         gsOIUQWa8vZbz+mNaQ9UlxNGOmZN2ZQiR4NvJBSUioKjNb+oejroUT/mOIM7PKswm7F6
         Kywv30R86JaBQjnZLE8PKtjrFo00PHpSg/ETdAkjUlyE8PWtLbGIY/z2Ue4JpW4YxZH5
         iO5bO5+yRuEDwf873yN6L2ud1V3lAOB6rsFVz2bCWgvVTUegyTes/2r8Rtf0l0xT2RbA
         ssjGkon3ot3yB94cHFrDtmvwIOsvc7l3MrvxbTN80N5BkciYQ/pa1iUN9m5Go71HX7s/
         EYIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281793; x=1797886593;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XkbeacOAWc1AFSp5b0casAhCvG+NpbVnrv6k1B32L8k=;
        b=N/qZUi5upaFgSnfkAzZWxboLe6oyqDWO6+nsbs4DTb7gSdLzyiGwqpt/ugm8OSJvMr
         1DlbSYVLLPso2aIOJ9ao0YVbWF6UPMAOthHPiY9PF+4Hp+Y6EWsvkkjQH7JK4s5VtRCK
         6klIzjAi12203O4tnE56t0L1khY0CTxxfkBdW7mGr6Ax/klBvWGzRCALBM7vs6qlEFCw
         6xuv9SaFyUyW/MK1ZGJxj0wmRCJMUq94pmULVk5EM3mAUHcy5ZJrVjpydgokcc5ArDBl
         3GmJlDFBXgyvgSTQCoCP3Zp7Ay9LAvznc58558iWJ8VlvrzJimfzVX2QXgPI4Ym5q2yu
         3T6Q==
X-Forwarded-Encrypted: i=1; AL+hErFed3ky9JmF0yVt4DjiLQ7MZkDcFoc7V9/WXcg/WpvSdZLbzqeBUwraGMUSmXc4Kutqt6G7WwweM3unxTc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ib3BriO81TkVQB00HsZANilxPOyPISd7fxjdMQxn/mYQByph1
	oWb8DPiPuq5B5MOlCmNOLU3RHaATwr582wjAwwpfWqf15FMhNbrwXS5U
X-Gm-Gg: AZFdTZepZtD8xpER8X7JpItMXMoMBOst14OOfzA8Cr83q9V35YNIlITvEV8UI95YQdn
	5JAJF7+ScxKYiFBNSbqHPFaI6UmKnA8SJmY0zXEoiN5v9El/DthcOZq/F35BBfcn1buHqn7uYbM
	QVwkfSkUkGpBMn8kCnEaT0aLTDCzhvuEURmR73WulHLNRFjErwdWS4t2yxHA5Jnz3i73r7bMqZu
	MSmG2loVQphYZmS6SgVQg+hZ1gBU6TdZg5rey1NZlJcfmqSi9QQB3upOOvhU3L0kVo7fxwAL7pq
	j+K1JIIoNZS/dS6L1qBes7z4o7b0Fi8OJqbdBZPGI039Fx7hKswOvKW5Ej09GDiyE48lMx+cIPl
	i1/fB1QKQnNq5MCgSyy3N9pQw+sqafu+h2iOp9XEp31AoonoRuFMW4GqPzjP61FZmKPQkqxIBkE
	1uDIShZzAHWD/1CQLhmyfjyT6Bn15ulWOfoNqJI42FXoSun6MU1KjxCSJ9xz4k1ggUfACVlFEOP
	cQG4ExZnAWtRFtdLmOmkwjUMAv7ijhDN9pHX6zntCyhguMG4Pyn7XhjZ99ctPl4IVTHcEBGVuc9
	0zOqrF5WpgDzECmb102ELlNIfmIIj4BuNiS1qgSG6CXsu/alCxN84f+6VbXJcMLXsefwo2N5qZ0
	zvu9/bWohQS0=
X-Received: by 2002:a05:600c:354b:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bc34d3bd78mr166173725e9.15.1797281793445;
        Mon, 14 Dec 2026 12:56:33 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903826760sm388634f8f.19.2026.12.14.12.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:56:33 -0800 (PST)
Date: Mon, 14 Dec 2026 20:56:32 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Simon Schippers <simon.schippers@tu-dortmund.de>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org,
 akpm@linux-foundation.org, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 j.koeppeler@tu-berlin.de,
 wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net-next v9 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
Message-ID: <20261214205632.2b2cb6d3@pumpkin>
In-Reply-To: <c4e8900e-0555-4d9b-a6e6-22bfe0574de3@tu-dortmund.de>
References: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
	<20261213103051.48342-5-simon.schippers@tu-dortmund.de>
	<20261213113716.51f50737@pumpkin>
	<c4e8900e-0555-4d9b-a6e6-22bfe0574de3@tu-dortmund.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 06:56:46 +0100
Simon Schippers <simon.schippers@tu-dortmund.de> wrote:

> On 12/13/26 12:37, David Laight wrote:
> > On Sun, 13 Dec 2026 11:30:51 +0100
> > Simon Schippers <simon.schippers@tu-dortmund.de> wrote:
> >   
> >> +				netdev_tx_completed_queue_batched(peer_txq,
> >> +								  1, 1);  
> > 
> > With the current rules there is no need for that line break.
> > 
> > David  
> 
> Hi,
> I agree, it is a bit ugly, but the patchwork checkpatch run on v8
> warned about it:

I thought the rules had been softened a little, allowing 100 columns.
And that is exactly the sort of line where exceeding 80 makes sense.

The other option is to shorten the function name :-)

David

> 
> WARNING: line length of 82 exceeds 80 columns
> #251: FILE: drivers/net/veth.c:1024:
> +				netdev_tx_completed_queue_batched(peer_txq, 1, 1);
> 
> total: 0 errors, 1 warnings, 0 checks, 211 lines checked
> 
> https://netdev-ctrl.bots.linux.dev/logview.html?f=/logs/build/1236171/15068454/checkpatch/stdout

