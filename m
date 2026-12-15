Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363872;
	b=CZ+3ul+wLZ9AHYHfuxD9hMf5Aeh9LRsMTqOu8gDrLtjYAJ7p6iNqtjgYdc4iPd7Cg9GX
	 o0g3dgtxHgGH1DPMZqRRMeAatgVeigGegrCHGc2wWtQyo1QD/t671u7EVxOgitybQjWFI
	 zlKb/Po7Wy0V6BNU+EiCWQUh8UmzGEuSzoYN+woaLbwDryySc+7STe3sZqqIm8IjGGPKy
	 4XrdBfmjNT7TuhIZFNo3cdDkxDeerqO0H9iY0MGRzzo2I0WlyimIo0uPkvvDonqzXyGCc
	 tDIi0y6NQGLRs7aVqIbyzYVumJ9ws9LV8d81oeFfnuDK8ynpUFa8GRRrDq75imkKW5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=EWGjZegnzFq7R1GVgcDrFoUADOnMLYdbhu8SF0aTvL0=;
	b=nCkQ4UNfEd2Mq1bYy7w8tLAWcxmmcbGbeNy6VfVa1orDp2S8SZfo/ZbJM0Ect9BJlAKi
	 XOAMuU/O8VfAauqiEpw5dPvDXdc7sGAgTtfutbQRROYM6PhBqh4ePNVzMp2tzxA4wkWrW
	 Ut/fCZiSAm8fFl1s6czXB+8dNQiRYHm4bJicRz14xQceDC/UO/IsIRc9yt+eJMMnVR/0U
	 GYLCr9nqZ83h1iLI/p5jt5VJxumTor8+Nl97DQaofgUnK2K6zQTNMEBNxRp4ddU2+6974
	 vbXREnc6b3WpeId6uVEn0PdGqvWbf0dcEwkVgwrduZbdibEL32Hf1o1kp3trYsrD0NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=u9Nv6xw5;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9137C60A2634
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9137C60A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=u9Nv6xw5
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so8475145e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363871; x=1797968671; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EWGjZegnzFq7R1GVgcDrFoUADOnMLYdbhu8SF0aTvL0=;
        b=u9Nv6xw5pv7tPhSNGTLWIziGRMOednOQlDIUz2bQAqfMB8+iixCFzNizH0zwm5Zql7
         lCN/j+PahOR3D5eNy8ELpfoz3g+Catoi5Xgfiw/icOXffODvG0Bs7M2ciL51PSyhoAvi
         RlYzl9twCzV9+IfL3x9As0S6BiMLGabKcV0BM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363871; x=1797968671;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EWGjZegnzFq7R1GVgcDrFoUADOnMLYdbhu8SF0aTvL0=;
        b=sxDOEEVoQ+OcGJTWy5L9qv4RpusIFPO5Bt9DrbYzyxjkCXpKx7yntQoLid5IEbVpWy
         N61fzaJVy7agRrNCESv0z1JEXULUD3bdtw4Ga3E3piuyTWwiRvC2xIRD7ZqS1xDn+/nv
         m7X8/jijjdPLRQDVPL0GLUkWXXIRmPLIXleMaC3yZF5kI+HRqeDk9E/hGmerI5XYCcTp
         Lgyr2ICoh0yL3c0Y8xG2W+MSkZ8IRZUMJEiXzMlk/1ZuINI4Gf5APTo93qJqAhZWGIoP
         ZCUH0Ap2RbnvCZnxsCEb59NAI/Kvfs7hrKMwtBZ7sX3uH2Gzrxcu5aVax19gN+HSdFTM
         XTBA==
X-Forwarded-Encrypted: i=1; AL+hErHTMXGvbB5Wb0OoACcUfN2H36K5wtO/kbXzhnnNzvztTEHGoQDgY0JTXBTgKfys8xB9ErTMhuRGmzAiAsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTaWWHDcTxIy3zeu9Re0E8dWafjTvMQygJQR6pF8Xhw23C9Afh
	ISp6zoqWA+2Lq/OiQ1jQmbUiDei2UkqUk+SiVO7bb8cHqTZrGwcI8pg7HfaYFntFwmQ=
X-Gm-Gg: AZFdTZcT6VPnAivXJwNrq69OT/Krza2Mb247SbXyVmFhIHZCui4V4NVTiQHLl7KSywt
	EdCGH9A+XtWvPMSuJKMwOOKO12TMAasdujKSIKFAJ8rSo7lC2lEEm+6ABGNsoq+vsSVyTW9fuyj
	yHFTSuwdCNR4x4BaAWpS53r6v5c889t2C2buerXhWFpyflnPHXJhGD+AOHu30CtvIWWNooNxFNR
	PmD4WP6AMyd7KivcPmuDgV4JiuNRBaTlqBwOOXXIKeotrtv1dzGkVqAlf6uIEgd+MljDea/HWVB
	aoA2+Fg5LypjHTENHGLrUwmuzbzuq+G5Ywoqk9F0CoFHejYBR+POv/CrCptL2ddnEBvkbBGm9RL
	L7E8IhBxqbsvNmeX8ad5zEJVngRb8ZzhmKVBNFEMPZkXPihjpSzkswcZo0URvhzXLiYY8ru0vr2
	HIsAiUmGnut+AzS39p3S7KOMS6FCWd9vzI0UCt/ZKkHk/kGsZs+pu2XdS8yZaGez6CD9ZgS6x8N
	ZM+zNhEGFXVYDSamlC6mJdcQqV1bsZ8bEThc13HTW4ynig+7Tf4VqLOe+oVZxus0RySIlHf0XeW
	OqoDTjfIVB50yCMQE6tsje1hPfoiLIcokGCWcEIcrY39KyV4VrE70T86WFp3FJ61d6FYewOh91s
	QWJUARiliERZN11dSyEJl3swQJ077N2mSEuUF1db+vq82emNWSHsvAS05jZ+uP74kT5M2fZbRLc
	yc6adJtiFs3tesh0ef6/Av0IZM/UAYXMj7MqBekYznGHnvvO+ePwUcOdoLEo6/YLRQORY3f2zXx
	gBhcCSoiw6+Kta7MWT8pK7W/tP2yzKnClw0xNCv2p2TSg==
X-Received: by 2002:a05:600c:c166:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bd936b5204mr349475e9.7.1797363871012;
        Tue, 15 Dec 2026 11:44:31 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad3csm587243f8f.6.2026.12.15.11.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:30 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:28 +0000
From: Chris Down <chris@chrisdown.name>
To: Willem de Bruijn <willemb@google.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Gustavo Luiz Duarte <gustavold@gmail.com>, linux-kselftest@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com,
 john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com,
 Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] netconsole: give the console of each target a
 unique name
In-Reply-To: <willemb.3797069e8d1fa@google.com>
References: <cover.1796594604.git.chris@chrisdown.name>
 <willemb.3797069e8d1fa@google.com>
Message-ID: <ayGYnLglOcwY05Jo@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Willem,

Willem de Bruijn writes:
>Please address the shellcheck failure in patch 2/2 (SC2154 on ksft_pass
>in netcons_console_name.sh), Sashiko's Medium finding in patch 1/2, and
>Gustavo's design feedback on Lore in v3 (with an explicit net/net-next
>prefix).

Sure, will do all of those in v3, and sorry about the missing prefix. It
will be for net-next, since 0d97bae9abbe ("netconsole: register one
console per target") isn't in net.

Thanks!

Chris
