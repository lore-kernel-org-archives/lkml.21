Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692684;
	b=F3TThJGDdvZU3/rT3t+pT4NmigfjJ5tI6Mx4KMwJiHUxw6kFf1DPFaBvW9JK6C0pIRGn
	 q5CzdFKdXMeC+KY59J6dMhRgw0JpHTIONjB3jYpl0CpOiJVM9N50CsekkOrIVa78xJIin
	 MtMDTH1YksYc7NUFITF5OMiuc80HulpBiGsYK4L11moFWAjmQNbUM+RnChreU/vIxVEwv
	 Uprdm7UML52klWdYrEEo4pkpqwo+YCFCrYK7CM7+uQrfBIDUZ/Dd3QPG48WWtiqqBsD2R
	 B7y1lRW7axjjLbQdwMRSZzPy/qmZbciSz4sJlzwnzsUdUMLiY/+E1iz4U92y055RqYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
	b=X92UiZM8erD4B/+SUjWWGDztQDEThgJSN9xkxoDjLNKru6MCq2T9R1elbiyKOSYo7AyK
	 GEGFoOo6IzAD8uDF6wJPeGypMMeV72FIQi6OJZTxW8xAPCMVvPthe+ikwoUQRcokKukIt
	 yLs/kusNQZGZ3axzyuBTkAwZ5JOXaxNwlXzXb7zkq0MemjDYiAyKTszaHisR3B5YA5y+c
	 KIpkCCEOzGJ9bmr8jCPnsgu73jxKnPka/h15PYxNVe2MxekG2BDtqVh+AI3+22gVzS9Qa
	 j3cSVxLfSGgoD2ZuN1kL6WtZDIfvVr0sZ7vqpT//ufzRD7dyMIQgaThSW7EyLr8MO/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGeasXj6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FE9606A680
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91FE9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGeasXj6
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5c0d8a835so44200777b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:18:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796692683; cv=none;
        d=google.com; s=arc-20260327;
        b=P8pwKJlJ5uDcApMvp5W7O9KcUrPUHnIgIK4sXtMu1uJwPGli3ZhDlAGGprda8UDbZf
         Az+QTCIhV107bd62l9jkqsvtje8hsI8MkW+v7pNhufgi8gDDEqDgtxetieccJNPEq1Pl
         nQ+V2TMQxJ3oVePP5MKLHMwQFRYfy1b01ond2aCy3/npL1qnpu+OJ9T2Jgrw5Wn36S7j
         opGf8Ay0IzJIptnm6oyOqf8rmocB7wtcybtJslVZ7LxcGDnaZiJvd1kJY1VN0Nz2w2e9
         5faphBSxVxgMawREE8KuL84oWh2FxvqAj6cK5WaoFqRKFY9GJKOuKgFluEA5vx4k5vtP
         hJVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
        fh=7fwytVvcG0usz+jOmKAH7IytghbKGlluv4Sl+Q330KE=;
        b=Dbs162tknfV3TLz+OMuRSiIA+2qRMouAT7T+0FH4H7PSDN72YWcXl8wyMe7Hj7PmKK
         yP46iDimdbYU1sIPucha8zLEyFORYNTEWm+2JfTXOWz/4wgMu0QLXPKhBjrje98ynSN0
         d4oEx9CnFseNf/aWFdC9CRjFFyUfvrmxKav68RTwSU4jqFg1BTl4927oI6FsywIgGr7/
         eflXW2FV7ise5ZNHexVHZhbFv8tIUersJ3X5GMFd7HYQZze0ikMW5VoweeL3MR+bx8uY
         uQ5p1Nuhgo79sxIEUEerHVdkUyr2fEHCrh/MLvGqWBnKSJkNGAdrxa2AP0CyH5bgUGZO
         VMLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796692683; x=1797297483; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
        b=JGeasXj6eU5V2xbjC0z2ZdTDqeJ0p/4Nk7WomMiXiG/F+CN3uM5Z2NiC1SZkzqc5Bo
         XrAo3NHdq552OvtKNh8MaI5yZ5CbXGMg6yay5s9SeWcecDaTVJx/AuIALYWcuK0Cfrpu
         i0IbMIkGa87Skjol/lcTlUbxUtrZ7GCSBw8sY7I5CaSxcuiELvSFRlFNN1uZ0Dhea8Ro
         NQm5W+tOdbNXEpKilV48MvntWQv+eREta1dB1P+yxjRHI96OsrnRj0va6hA2Ta6jL4F7
         bqa4Vc7LORCjqmnB8cCgzLsL77PyxfEMA/1BAQ2Ydnxok/wFAgHt8YJ3EtocwQItjco1
         kB4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692683; x=1797297483;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
        b=GaDNcwiZzbUXnO/DluJmQHQV5vW6IMk/hw5f060oPYfOsbNExUF19tNPqMvmJK2J2/
         MpoZBbhdVtt17x2Lb4uGYFu0HkoSpZtMOUwecHnxCKYe+WF2rhp8IDPW/o6y6vJ0RC9x
         b+Q+nXE40i46+XspmqXhV0yKKl0YGgVgmuP4cGzjJKMMRHB014bmTdqibeEQrSJWo/KL
         0szMpx9hUkbzz3Fu3O+sX59EzXspzYCLpVUu2NJYWRm1eZgna3cry+olHlUuB/DP1yMp
         A1YmA+2/Ev2Tfe6ZCAtg/QAXo79hy9FnQdpN+9TSHn7hZtewmKCgZg9Si+d2aFbov/fX
         xHZw==
X-Forwarded-Encrypted: i=1; AL+hErGXibcyulv6L9X1xD3+HasPz66IG4vQQC8Urnp3pgf1vrcTW8KOPlLouRD4K/k1Fkn7kHoIRrkXa9xdtFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLI24RBGtBLV0iEF5kEVQnMGb1UXmV6kFVay89tZToCn2u+GGC
	A9Xc6ETyGmFU9qcbMEBL0oNFYqKuh3TpV1wkFc/CQ81dNHCzbfXWEeeEBEn/zZlW336l4l/0quJ
	GBRJH3+bZ5Bjgy40+zP3z978VOL8Ydj4=
X-Gm-Gg: AZFdTZf7VIWi8P+3H2HdrM/A0bhrbicjGRsVzeRdxX8dI/GzrCusI/fzC3g/ZDBWMbe
	n35scYvuaFMBDfsFaQsN1qnBXHHmaga0AwrdTfM6Sb8au6pOBGDSxP7OlbvraetVD2Xj09t4zKw
	dI1eUi5iB9nV4gOsqUJ/QtqxeU2uKb6N+UHQjWYPfmp2NSg2kSjsOYf1o3vekZju82pQhkG0YRS
	9rA2x0xm8MsAHITZsaNaieoY2yFfDBQUNoF5NjM7FJDDGHsyFRTZeoe5SiEMZ/H7EqT1n1b8W+f
	40TsuYzdU4qy9XWwdwuDeO9eb1MzndnMAePUApMPjY/H+7e1CiyPnms9WApif2AkP7i6de2TQff
	XAOpmd+XzR3lLZIC7j1sXtolEKNR3z8RrXMOBLQk=
X-Received: by 2002:a05:690c:6383:b0:8b4:c9b1:ba6b with SMTP id
 00721157ae682-8b660d4a910mr57487027b3.23.1796692683531; Mon, 07 Dec 2026
 17:18:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029231339.9497-1-prasanth.padarthi10@gmail.com>
 <20261029231339.9497-3-prasanth.padarthi10@gmail.com> <333503127ea31e23726731aebaf4f06540c835a3.camel@codeconstruct.com.au>
In-Reply-To: <333503127ea31e23726731aebaf4f06540c835a3.camel@codeconstruct.com.au>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Tue, 8 Dec 2026 06:47:52 +0530
X-Gm-Features: Aa3M54qujuW_liqPN9XFEt2evc1lbuJIFrR7ANW0LNCrUweTxMkBVP_berQZOYI
Message-ID: <CAMFFDGjtaDjE2bTMBomcbAue_djGg9RKDz2T1BDqW47CiVh8YQ@mail.gmail.com>
Subject: Re: [PATCH v10 2/2] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: joel@jms.id.au, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	ryan_chen@aspeedtech.com, billy_tsai@aspeedtech.com, 
	tan.siewert@9elements.com, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, openbmc@lists.ozlabs.org, andrew@lunn.ch
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

Thanks for the review, and no need to apologise. You're right that the
cover letter and the patch 2/2 commit message describe the devicetree
in prose. For v11 I'll lead with the platform overview, the use cases,
and what's motivating the upstream work, and keep the technical
description short. I'll add any public product links as Link: tags.

Best regards,
Prasanth
