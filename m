Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797877245;
	b=ogbZkZp5o4VwMfL2fCyCi5Xo6MWsPdheXgkTmtrT/kD6flTRTd1Zp5kNeImSXb/DGjqa
	 MPLc+0BCWITwe2ehc8MZCVUNfQxYaKg3x/rcKUupFmAV/YA204LJspE2tk2dlUoWgt2Xh
	 QvZZJpfMx2bo+hAV1iqAsgfCnqTfJG4h0OejG/7Z1/uyRJDcxPz4FSZlm1i5m2ofuGFzH
	 zks8dw/BfuFfVtTIcTEljh8HnqczMk6QzGLrAcUpmAmWS8sgbHl32CO6wyqQJRzZF3KT4
	 W7Y1QCaW8W7+vUwG+RViLScIhAtBCIWZVp6cNOYaV3IZUZOQC8blNYKpAjEbaT/ZBFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FvAZmHInUETjmmHC9abPKL/+xKas2uW/GxF4Ho9DWGk=;
	b=gTGS0YFJbNBGTEcGm8Bl074MQzu2XJR57mspa8ELT1GTufHeNtxTCv1vLqZfEL5C6ZXF
	 +IpaDl0jH+EOJ9oVjlYZhiOIafcqP8wBgpqSwcjHPryHkwGLhxsl0twlPZ6gR2GQcc/uF
	 OTeTgGyxwsfrXG7t1HUnc4NnLrZGi4Ar1ZJO2vOJU/TnVA7/h/LJCiFjQM+SVMY08LFDZ
	 kIhaiwChDLkg43BRxHMDsA1x9mrBHDVR3JZ7Xd1VgFNrAlP2HzY38rCofU+LBeplPqZC4
	 2VWxe+Si//yMHJnP6rLkRseKGaM7AIYmoyxXMjFm9KsB069CG+8N8CrtTSH0537lvkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7tfwTew;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.67
Received: from mail-lr2-f3.google.com (mail-lr2-f3.google.com [74.125.230.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE0D606A604
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE0D606A604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7tfwTew
Received: by mail-lr2-f3.google.com with SMTP id 38308e7fff4ca-3b0291f7d29so280411fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:20:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797877243; cv=none;
        d=google.com; s=arc-20260327;
        b=kSAAYA7RKLXqbBQeIYD2amjf7K+qR6V0C9u/t9+qNv/tCv2vzifRNhAqtIVTurAVmn
         GAIb1L6aqFO6VZ5an2R/rR1sinCW39OndPNLeZK7AiZic37tpaCMc/HcIC7sW0TuVdUs
         XOF9uSzClwVQxccYIxGjZEb6Ab9kotRn/4fzHq+G+jyzQcIDOTNdB+O3pzbLiKCNpb/a
         hv1OEGChMXuFiR4JxFAry4T2QEaQtVQ0me4KPFPGEC/9IvUAio4ForOcvN3tWu1xKQoT
         sViKpyB0o+9/VJpk+i31sIZUa0cPOLaE4tjPsprJ0O2e7jS9OqI4FwyDQ8NIroCTZfT+
         bzIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FvAZmHInUETjmmHC9abPKL/+xKas2uW/GxF4Ho9DWGk=;
        fh=mK7qQJ8xFne2vomBjD0FDRr0e4n2b0r311mHF0SzVlA=;
        b=c/lHR3WIl1tlJrKHpDHM7rug0TdwmTdMz7Vp394KMATjHmEOpfISGGhDmJysufvufC
         JmrWyLmFhCLzMrTKsxXnYDzDQwKN7OyHUhfqK6jyJVXXzR7O9aA7ByaOsvkk703GAt5P
         2xT5Aa29ucSfm3jP0f5Sp1yLOReIZmBtjcVLI2iZRdeuIO9ayiuIVvSROPEFdd29OvCg
         Apb01hmKDpzxrAihuYiPXFq3vAAmrDOZCDaIACgjoMDjaM7WEI0vk9VoRkZm+lR4GGh6
         LEmuVynBtLfb8l4OAwKZ1WFuSGK2idccWcpUFQksvvh02MZlFCHmhu6LjtK4EJ4b7NxT
         E/7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877243; x=1798482043; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FvAZmHInUETjmmHC9abPKL/+xKas2uW/GxF4Ho9DWGk=;
        b=j7tfwTew0G+sInKzctoQAPGKATVm8mSFLCP3CXLmZhlrp7utK/Qj8ZjJ3d4KYYsC+k
         3uyPWLMheoSg9QyCzP08uI3ooZP4Lw3Cjc7Ff2pwcK7C/QhSpkS7d1ILQ9vBLF/fR6jL
         /fvvkQEANJRKKQtBM+mSJifgQ8R9uwBVRhaFCL8otf/cF60VEcB6qUSzP50UNnkLsuL0
         nogknQtC2R7bjI1w+9UndAsvb/9JN9iNUacDjcfWhquUHlnRr6fu0aFMewOZsT7krYeJ
         MTQCQSyUbBiaZGoHXnf5ygz5/iWx3Ezjs/d+OkQ6DopD25ExQlxjrXlSxGEpQhS844+a
         Jdzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877243; x=1798482043;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FvAZmHInUETjmmHC9abPKL/+xKas2uW/GxF4Ho9DWGk=;
        b=ywp3iuU6jLJeHXlSDfI2LwI28gJJJzrcJLVDpORL8L1L0lvepXHscfxKdImlyHcjwa
         D3ttPjBrsc8XB46wsCseO+aaD7FsEPt2ZlLPJU9FFY1lsGvxw/7mLDmzqa1LOp+MYvTd
         wqsmMcLuvPNcY9XPYUUBbJuN6ag6Y1qRQd7t/i0/UTI6FPVlqEk7zw66NJa1yF7haYBO
         odSTymzjShADHRxYYkwZ3C9nvc0H9r7/Mu1dPfx+pec/JB/Imma2hCnxasuM/PjjY3LS
         cSCdUaMysj1fmZr6bP1EPAwgsmlgbfZggmnRrTAvl6pcc/TXSjBUBRvEAeMUXaDmYsVg
         30ew==
X-Forwarded-Encrypted: i=1; AL+hErFqA1ntN7+1yZx4TJTapGKyBQEUkFz+WKRXCfSA/lEmoY9GLqsf8L6OGW7WVd6CKVpyY1fdSEY/Pk4bbYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1JucaRxC7E6ZCgyDR83hjblIOEz0VndSaNrV+P7q1GRV7m6sz
	m2JuZRuGVjslbBV9JOuFWvAVHjekPsc5/q35LLmIHzKQWct4AgvRf+0/AFP0pr2ZmW4G8LfGj99
	6vamyAEk4kjj8xAruSjZOavJq1iNy4MWmcC0UQGgEIfAN
X-Gm-Gg: AZFdTZdZzHnLVJce4vHj6Wex19AUXmGNkEEaBgWI/kWbcVEoUHFaQ+RvuNShPzD54Cc
	9esTiTSn76PikmbkfcbSOUOTmhf7m6s2zOV1tAhszgwzg8fuDBw07Ue/OQ8jO5RGQP21qRVMoR1
	XGK4h5YV4ZA9HqxBzC5AUJgBvRWLS5KgSzKhnT52LTtmxsLvifu5Qr+FKXAs/pYGnmnGxa/K5Qn
	fetXNpa/kYe7sSZTKk2PEYhecPxv9Raj8+2DfP5Lz77gQ4ZAErqWdkCWNW3jmYwKzPPUQi2L4Cz
	IgvdFvsFTqB8rJQm/tofTYi6VVtlAg+fPk7YO7K3+vh8C4dPXwE8H/zdG7MosEnYEORCGlkyTzW
	1IjF30dkqy1SlphCtSKqy1oJKcXQk1Q7cO0tmlHi++u/h3a955VxjLYezsjEfmusPpCNRJTrFs8
	aIvuo4eIUCG1H83VolcEr/UtQ7IcY9+3RmGmBbTDZ8v1/6lzo3KtM12TmkhTn/QY0rkw==
X-Received: by 2002:a05:6512:6193:b0:5c1:5746:9c3a with SMTP id
 2adb3069b0e04-5c580a94eedmr1507293e87.62.1797877242539; Mon, 21 Dec 2026
 10:20:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221060026.34610-1-langerseth15@gmail.com>
 <20261221060026.34610-2-langerseth15@gmail.com> <2026122150-daily-pencil-793e@gregkh>
 <CAAY2dPnj4Ck=Tax0X7wpsSHbeb4LWt5rLHFb7tiDyOLJTiPySQ@mail.gmail.com> <2026122152-affluent-angler-9714@gregkh>
In-Reply-To: <2026122152-affluent-angler-9714@gregkh>
From: Seth <langerseth15@gmail.com>
Date: Mon, 21 Dec 2026 12:20:27 -0600
X-Gm-Features: Aa3M54ocdqp395_w_VH-r00G9LoxsuZH7wH4IprNemnO2ttkCPt6Uu2BFiJZCX4
Message-ID: <CAAY2dPm1RWkSKx3WHb0szUHckCp0UcZ6MF1U4CuBgLh5SC_k2A@mail.gmail.com>
Subject: Re: [PATCH 1/2] scripts/dev-needs: document interpreter requirements
To: Greg KH <gregkh@linuxfoundation.org>
Cc: saravanak@kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> And please do not top-post.

Understood, apologies.

> Where is that?

I reproduced the syntax error on Starch Linux (Arch-based) using
the BusyBox ash interpreter provided by mkinitcpio:

/usr/lib/initcpio/busybox ash -n scripts/dev-needs.sh

The syntax check failed with exit status 2. This was not
tested on an Android device.

> Why not just stick with bash? What's the problem with that?

A previous patch proposing a change to the Bash shebang was
rejected by Saravana in November 2022 because it would break
his Android use case. There is also the previously mentioned
issue that there were non-POSIX conventions used in a script
that calls for a POSIX interpreter. I have a POSIX-compatible
implementation locally that in my testing maintains the desired
functionality.

Referenced thread:

https://lore.kernel.org/all/CAGETcx9fx3TcgeD+pMyp+LuGfd=hOo5_Weeii2W1Mbd1T2Ua0Q@mail.gmail.com/

Saravana, is this restriction still relevant? If Bash is now
acceptable for the intended target systems, I'm happy to
pursue the simpler interpreter change instead.

Thanks,
Seth
