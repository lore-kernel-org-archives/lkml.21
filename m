Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945270;
	b=lWNct2rKSaCAY1vZp2wl+gnuViTQA/xtGMLl76vwnFr2yWN1KkGXcl+TPWXYRC5Z88Re
	 xqVSlCI5a0ae+h/510vWWbHeVAM4o1ldM3eJv11AZr+7xZE1CpjqCfhLpz+VX7Kc9CYmk
	 aAu8lmdwK0wNlHpWC94bR/DFwY+RWRZe8O3yhtxQcjTzBcSc0JVB4tJRAAv/UiTGdyD5n
	 JrbbBgd31CcuBi6hx1QaU/krJd63I702etsdpWYEj+zmf21n+7kafHeZs8pwC394hf1oo
	 15roJNBJmean9wAkKt5jmmMiiUWmsHMLA9HA24gpoCWqByRAg94CyELpw/5/V/iZsOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=YrfvBXx9luQuGiyNHWiiYqez+PSeiA1NUr7eJgwrjM4=;
	b=ROgyfLux8nEvp4MT65svX9xCvaKEFXYD6mNaldlYO4v3R8TY1Tg9nisoVXNEQWxzBago
	 wh9NA2ODq4VMWpFXNsU/hxWQf4k7W+IHfSIduDPYs5pnWxo/r6v9qzIg9y8d8tI7cVjQN
	 iYJ02W7YJRroqk3gtFEZSfUm8bnNk4qFspDzU8xmb8y3Q8nBhWfzU1xUAY8WzLLmAjySY
	 ASWat19ZHSOnSQSOakw1dx/OzrXYfYBbwcBmh0qz9VX6f+o3lWRvsRBWqPOepsnRtfPVx
	 XVN6TNkva9xxuGUjezdaM64JrkAALeRN7PfbUU0xCYO3xH/SW1v/RP3WcC5adKATq5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5XwYleT;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FB5606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7FB5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5XwYleT
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so464488a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945269; x=1798550069; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YrfvBXx9luQuGiyNHWiiYqez+PSeiA1NUr7eJgwrjM4=;
        b=W5XwYleThHVNUWoUJlfw4v9o4QryJgH3fL0eb9siPkGH/I6gnT6J1/8HcaSRCe4fxf
         5UcVsLH3V5CHkm3Y+/HJPDwxhsIw8RCjhIyVZeiMUR2wvnUzRgdW6FQU7LsbMbU/Z5vY
         zQcCg6v43uFoVEH/cQwxkn+EgRJGRp6sf0DW4bJjopJx4p8t7gJ0CHyMAEYigW/RyD2t
         0mcSVs1trGqxxdQr2Fsws8pmnbsLn+Vhn9VnvD2yRBoO3NHLeefBQTJ0R1HBRAaTGqqU
         G3yrHKrGv89T5vN6y2RDpDRPwYJvKzHmuPJrqexqWBelR85+QtWPCJqoBEWSeLYSB8K4
         iP6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945269; x=1798550069;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YrfvBXx9luQuGiyNHWiiYqez+PSeiA1NUr7eJgwrjM4=;
        b=axF6rWW2MW+tzDnLZFVAyIV18rwNl/WCa5cjXh/5zDcFyn453L0SY9wenMCQZOYUj0
         Btn7N0uNudKlGKdXtCbn4nuGZBIIRzoDg3oUc9kBoqzW/uO1b3Q8wN0uFOUr6L25446i
         2zX3if+/LHpFmF0FRNWWy+1bjxb65oJNA+JfcvRSmVFB5qiZFpQ5k3KmHiW4y3+Uc6EJ
         ALAiExXeRiOY5jk47V4KY5TQiY5D61SLdJ+d1cEx04CjMj9udO/rOJCsgeo7XagIyW2F
         qyLxmkX1HezPOt6C7WtJZnV4ji+UnWANnV8vxkCE+6qZBGuxm51r/RPkyUXf8yEbfSmn
         eSDg==
X-Forwarded-Encrypted: i=1; AL+hErFaRp6vOApUctzEGETXXrfC7HFiIb/atRAYqziAbKWV4vWMrfcPRP+ij2p0GhdRyoORke2Z/0NlOqgvAoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpgk8XkQUSNlqPDmneWMjBhyjJ1FLy36IPFYm+Aq3GnJYT4jhM
	LhOmrfzzwRs+CnfgEWHp5WXpUvVj8xzaEgkxA4zfraLe+83QcsqFYnmgq6bsUCwx74s=
X-Gm-Gg: AZFdTZf+3LDtxhIN8uyHBKIbW6XQ65G3+V4SyxhY/AQIeWf2AZZ6Qhu/98QoknOuZWM
	emLHILoar5WGnJQiOIhfMs1+Yjel6IugaqSrdWa2paX5Qes0DpoeaPpSA3gKd09SnYzBUSJNE+V
	4YVdO24WdcTXzP40QtN20YYDetHB2GM+iiRF9C7/CnJWQbdOiipl80+4FkYruB3iCrL/na9WyRQ
	drKNVhe2HwTN/laupulcpH3E+qUjK49dyDdRcY2mVP8MwqpUkgYsUID4aMaeWXG/xE9xUqu9L6u
	qaz9fJpg8UWLigSlpwTOTclX/RoMkq1K76vWsr9yRqwe4mB9yi1UePpB6mBVIsRopn+OoxYO6ti
	8f2zicr9qxFxKSpNx/YOkHiFg9Xl5nJpxUwLylfpPibJCYDDi2FJpUQa8GFuY54lOFmNd83JVeS
	HQ0T19kSYE62bZG/4YVnwTMyYaCqNJtKvPf/sFUQX051069w1o/amyNnUBfgAsgkPoFPfZT6L9Q
	nPTiQAl1c48th8AeWsjyWR53IHAgWVKP+XOFieytmrgjBdbr2jKnmy8465EB5OgLL1O3+Uz2GKZ
	uUVVXGGfyaHDr2qlj73qjq0Zl5nWxSld2lxPXMQmZWYirdp/oKCT163+Y87whuvmAw==
X-Received: by 2002:a17:90b:1a8b:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3bbbb44f27emr2018216a91.18.1797945268895;
        Tue, 22 Dec 2026 05:14:28 -0800 (PST)
Received: from sregs-v2-outgoing.eml ([211.178.18.119])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm10847309a91.5.2026.12.22.05.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:14:28 -0800 (PST)
Date: Tue, 22 Dec 2026 22:13:28 +0900
Message-ID: <179794520856.3191.6530886464594825187@gmail.com>
From: UYeol Jo <jouyeol8739@gmail.com>
To: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Cc: seanjc@google.com, pbonzini@redhat.com, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org, tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, amirmohammadeftekhar@gmail.com
Subject: Re: [PATCH v2 2/2] KVM: selftests: Test the sregs round trip with
 CS.L=1 outside long mode
In-Reply-To: <20261219231613.308122-3-amirmohammad.eftekhar@cispa.de>
References: <20261219231613.308122-1-amirmohammad.eftekhar@cispa.de>
 <20261219231613.308122-3-amirmohammad.eftekhar@cispa.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

>  - nested SVM: L1 runs a 32-bit protected-mode L2 whose CS has L=1;

I noticed that l1_svm_code() sets CS.L but leaves CS.D clear. With
EFER.LMA clear, that gives L2 16-bit default operand and address sizes.
The in al, imm8 probe seems to work either way.

Is there a specific reason to call out "32-bit" here, or would
"protected mode outside long mode" be more precise?
