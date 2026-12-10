Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939142;
	b=RfX5mcGUPY8Hjq4DRVy5bSv/QrryUYhDKgrQFpr2rpSTSPz5z8myjfwR7tLMOMuTNAio
	 +K+qhoRSLVkwkne1Cjn/dowLy6KVNsH8yHvpt0NQAgRi+SWsJ/ZPbT5Jzn2unh63EwG1b
	 Gv+RdrmnFzyuy6xFqjLdyeYrKySVXfvOZKL+eIaMPMOIarY3dBnab5eAn9kW86VK38U32
	 pUJ+0kfwUn09XDn8wC09mkvxhfC7hmvbwT04XaDvaqrxvTLj+rUYQVYXbX//ofuYdMQkC
	 lKAOXFyH8a7139zH348uHg2l+0mw6eGQ6jJHQM29N+D+yZxYtihqfNwHzZpSgKaFcXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Rvlab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=NcUbtkfOLYjlfwqZ0JWAdHjUkrHTGwa9ZrGM3p8GZME=;
	b=soPt2YcGrsj2ueKH3wACFRdBBL33f75hoSKcV01fqT/bQX5vzsCUXGDwdIHBqYq9YUAo
	 kO8pc6k5BU1zFYjMrIaYjEIw3YQ3+he91TAyXIvJiAOh8pSBc7T/TaSHktbMZ69x4cjR5
	 1W29VmE5QrtsWG+AQSFfp57q8ccAHcFQCKXAkhbrucWj/BE96LMYNohcsSNhHiMUR53VK
	 rnhmwwNn1bTeJZo9RcEus/6fRk7NOpbIqZZa9ju9w5R7gXQ+FbeQ4/PSerlgS4OwGZjWl
	 KdEZOizcYOH49tVStLQTr4x+U2AgnzTDs4haeWhk90n2fQYHZRa+ITiQAm0pIdRWoZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DXAnhiYt;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0753F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0753F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DXAnhiYt
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso111631a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796939141; x=1797543941; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NcUbtkfOLYjlfwqZ0JWAdHjUkrHTGwa9ZrGM3p8GZME=;
        b=DXAnhiYt1uTv/0X35Z6dBdnVKu7YphvseiRueqIWZqbhoFOg64Q8OxvDuaupaJnaUc
         XxAyyRXa9/wjwImzOwgBpMBd6S6PiJpKPJfOy/fAneNfvC6C7EaquqdHZB+jlbVkJ/Ug
         m60sE5aIKwX9DQNt6exmbJZP/IsOsxq+fC1sW7sNy7XnVgkT6x5NvxM8g7G9xWzvqKIy
         rw150HJuSw7nOnbe8q4uzTz76Q/PETiXOFs7cy3+M/WpG774HEnob8J0a7s4QQ83Zo+q
         S0JY6MSvOHMkemLx1GJ/B58Qbg+f1EAGJHDv5APwm9F6ul+oKTd4Esbk/yFSfVb6WDty
         cegg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939141; x=1797543941;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NcUbtkfOLYjlfwqZ0JWAdHjUkrHTGwa9ZrGM3p8GZME=;
        b=B436X6P6aAwOU/FNHlp2Rs1ou/8QPm/Q8zzh/5NsX7U4ejY18lcFF6CwjcfNHikcEm
         tso55aNh0f/mCPJfwTWBR6DFUHO2kH5i8qe+2S7BBwTHQdg6rC+RI/g9ywhQQuZqmCCu
         sWAVXL7THVG6111BkF1nAOwm/2H9+26GifanpNA5tc9vM7EEupI+YEePPjD4o4eCYxl1
         8GkM6J6rt0ICw1vSt8hy3qAY/3mRmB4P5cVgEsfJHvEUtJUi9eJuKuKepWrRSA7O13ya
         +vL47mBQWPRXv4+pH9lhBG+pQvtUHSZZd7L3EDNpSXHeRZAR+1Q04sUyMpXmLAtQj6+p
         Dq9g==
X-Forwarded-Encrypted: i=1; AL+hErHzIJJPwClUnLfC64XQ6zermtOPiN4at0bmWZwIRWulLjo7oJSZyFx1hVVzFRmf38QXpqalLXyAOXXT1FE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7nsN2RWE9/Bo7npj2/cYDeAlo/K19z1LyWwH+7Ec77fC8n1ui
	m06hmcGz81mthTdo35IAwn/AAUUJ2dFbSUpUeIghztgJGv66GF4a8ONic+vs/KvMZME=
X-Gm-Gg: AZFdTZcNMt3nGWAWZ9ddM/42bZdFEmeTd8Lv3jvjviBOuNkKicDVSIU0mHM/A8VNH2+
	E2FXC7LycevmCDrOk0eJ+LmYRDNatLET4BtvMVZQ5IVz3ocGC7F7s63+jYKxgA+HQ1Bw2VR+EzK
	anq6sWC1O7xYOh9BtneJV7Qne+effi/yt1GaZkK9T/TZHYZCj8vMJUY+wcbZoe+OLb1TUhiv3r2
	2Hdy2ohjEWxB81tCQb6afv7eHixnRbIaYrmonBLe9qc4A0DSdgUZu7IzD/BLaK2OGs500YMdHeo
	mwco4v0Zubj8/iZhoHHzk3KhDVSr4Yj6SeuOodhkgKsjMy47f6NTVCYeSs2Ecdr5x8xCmt2Crl0
	M/mjT0fNvFpo7cdca6mdR7F1Ml7kh1SB/g9R+7fbcjciD5xfSwhH/bFGhfJdJ9pfY8YdlsL6mAF
	XtEY++tGgrWaeHtluGeBUxHw0rUVdHN0deZlkIbt7cgiH5zb+sqRAG5Epp/ru7bG2GfqE/VGM4B
	TRSU3BWSJyCgl+//W4Lv9awyUPeg46O0UvQRfnqv6JfkVOnVKXrBU3VuqvlaNjWQR3mqvnc4MxM
	Jsp1Rh2qlvraYKhqcou+vqWg9w==
X-Received: by 2002:a17:90b:1646:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b8ba1c6699mr374632a91.8.1796939141353;
        Thu, 10 Dec 2026 13:45:41 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bea306c1sm43419a91.0.2026.12.10.13.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:45:40 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Yao Zi <me@ziyao.cc>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	kexec@lists.infradead.org
Subject: Re: [PATCH 0/5] riscv: kexec: fix kexec_file with CMA-backed segments
In-Reply-To: <7hik10na8q.fsf@baylibre.com>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
	<7ho6asnbpj.fsf@baylibre.com> <7hik10na8q.fsf@baylibre.com>
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 13:45:40 -0800
Message-ID: <7hfqw4n723.fsf@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Kevin Hilman <khilman@baylibre.com> writes:

[...]

> The slowness is unrelated to this series.
>
> Why the clang-built sha256 is so slow on the FU540 needs further
> investigation.

Found it: the purgatory stack is misaligned with clang, so on the U54
every 8-byte stack access traps to OpenSBI for emulation.  Fix posted
here:

https://lore.kernel.org/r/7hh5gkn74l.fsf@baylibre.com

With that applied, the clang-built purgatory on the HiFive Unleashed is
as fast as the GCC-built one.

Kevin
