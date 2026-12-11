Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004836;
	b=BEdEWM2Y76RV21z/Uk/f3FNUe6rKUDrKsZBaz0aDSLVqQ/NY3tipYIdDmy495j1nSncz
	 UZ7QO4C7DhHF2XN5/N6770OQfXr+HCQELVRdqJGpgGu6CrvxXzOcNlFAmPUCAe966vxiP
	 HnKKchqyfMVVmBlY2qaOa9CdHKkZ0nLhkDT3CVVYMcCckT+KJS79xUOsYha7FVX69uAJN
	 86CPUGk7s8X8ajNlyonX1yguzm4dr3gRKmu/oy+n1i5Y69s/xXn6IFcqJYz/OcJgCVfAw
	 9to3ALqCeldlTAR3KMoKt826FLx70I71F55TFKK1neXLcqxzA4PDx8GRQ3ryi0L1zwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sfx6ibhiQn9H41ZJ+rHLUaLvzw68UVLJSv9R+/BnR7Q=;
	b=CF8SyZ1LGFeEdlEgJ/Uf4Za9cmsse//rVnVh2d646nsK+Cstoa0KzsHgjtiJ9MI7FZIx
	 5pKaOvdhhozACmMJ6fximVRORAP6sREDyyIwBlglhQnY4vSXhbwzdD2tUIRU0A3wF5Gex
	 TVIiI7qXgBIpR45xGEgj8vB8jRGxFEsmsWq2wguy1WCIXoIIYXMXvxQ47FRdvh45M5qGe
	 6xb8mCwfbDv6apvI+ynetWHPrXaJe8NJ1Tfi/GRKWD6CYa+odwpHyMi5EH+iSlm36cIDQ
	 y37M26N2EHRXwdmAugk+WF96/0FrSdVLagirTOErCZfjl18+Lb2LaBOJcbwaA0mdroQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xXkBpXqr;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2709606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2709606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xXkBpXqr
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso1349206a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797004834; x=1797609634; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sfx6ibhiQn9H41ZJ+rHLUaLvzw68UVLJSv9R+/BnR7Q=;
        b=xXkBpXqrLVfwIReYnP9RZdegmk9A0CzZMO5PPgUpNUdkIiie7iRCSIiE5y1Pq2dH/5
         4YVQznjnfPeimt3U9NXSpgJGS7mbwdXmZ4oOudj8lKsYWwywg43eYfH/JVDmb7QIntMn
         TFrribgSTFC0JUWgyE1zbVq/H8W5+f5h2xcBelpuY6OCK7YB1+fkwv7OnUuu4OoN9MeZ
         e+5nbVbzyz1s85pDaPgTcmZoAXQ0jwfgqa/wvCrfksoy68sSKYhsZ7S/iLISM4cqunzP
         WWgpNYMgx5VuAIdri3MNXpBWFHrmxNvGyfSd2koLguWF15i4556Ie0bOEp72hznRiXzc
         2r9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004834; x=1797609634;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sfx6ibhiQn9H41ZJ+rHLUaLvzw68UVLJSv9R+/BnR7Q=;
        b=zEazo9WZfegSx/5OwVko7IChQeZ264J/aTgjezT3qRiD38AdvUvJufoDCrfpyMJc1h
         OE2LD+qg0wouUNuq7pTsgZK48WJ3lvS88vNqewEVah2O3NdV+hLlxsYbTuqhxTNF4VY+
         sk0H/7UZbk1SRUX5BDOecupcNOJm9BIIKyG1Wv35fbHy3Z8W7KVorFrxWa6+E6B5mUIz
         iOOhSNj4qELi1ePZYLjfUEKhI2Ue1WWdLnnFwKwuq2YBlduZ7HjKF+xRlSERPGBeM9Ry
         TkVMUvoqmem10tnNOpmgI7ZfoLJriDcFNq4DOr8MM11Ma3wqlGtHbe7ds/IklQ0etJJL
         VDJg==
X-Forwarded-Encrypted: i=1; AL+hErGJrUVPUEtnFfsyEVRIiqoWwHeojA12wCPuIwF/76uR71QNJMuwe1+hsFK4qmiVZ6HDkaKDBDeTOrR32ng=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjfPzaeYeLvX6UZW2JzZQhu87ZDEL7QY3OB2ohw6RoGn+Da3uq
	xaiBrvCfDGJqa6phqKLRKCIFzbuUJ0z2piZO1sghPcSx8suRB6Qnh+P1ljopnq1wI8A=
X-Gm-Gg: AZFdTZdftMQ6BmM/jA2cRRtMDuiPnUyYh+tHRRbbEUqSswaeg2va+wPt0zUxDkN7HCL
	fJLIOUGI1BFusjZz+j9TkQfrUEcSLgmvPQe3pA0CrVCbjXuO9f+rcP7so68EvcJHoT8DHXKssVR
	qsZBPmv2d7WiMnYnUjUlVaxG2aTLns5Gz0aP4noUEtmpYQTayu2nteEjsJvi9lbWJX3bR2Efk9d
	IeBzwRdAwU0Aacatpe3NJK7TY6lAbrrYMJ59rM2nRDqPA2PGbkm6HsuVpOtmJo+nfMELXG1aiPJ
	9Heu6FemDANUlgmk4QSKXQLDBP+pWkXpm05EwTj6TI9LybPugxj8hjjB2PsOfSrZq7X7ezuz2I5
	q0mL3j1KNvIDsVhMAl4eAT+INC903ZfJcR0QivTYRW2/IwsmtVcE3ATryJP/4otOA+KWv0cPtVC
	yfMpKYmr8kfnlttkOxuOZ/77PF7Md/64Nf0+Cq5facM0XTCn1mEuoy+36pjZpQp2yYcXazs6T+m
	ositncJiUKE2q9FtENXHsZYSEt1O0TSzDZjEs/soEtEuckLu46D69/WF1dY/e9grFunMyS2IYCs
	gxnwza3vu8c2qAJR2dC/QlrR+wq/UBQD1sIGC/PnBix5pVYWHgN3Ykb/
X-Received: by 2002:a05:6402:e8b:b0:6b6:4dcd:967e with SMTP id 4fb4d7f45d1cf-6c16b92ca97mr1868625a12.20.1797004833541;
        Fri, 11 Dec 2026 08:00:33 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c25c05712bsm345044a12.12.2026.12.11.08.00.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:00:33 -0800 (PST)
Message-ID: <b0db4f25-20bd-4dc8-a94d-d166b2c46485@linaro.org>
Date: Fri, 11 Dec 2026 16:00:32 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/1] perf doc: Only warn about missing man page tools
 when installing
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, Clark Williams
 <williams@redhat.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, Arnaldo Carvalho de Melo <acme@redhat.com>
References: <20261210212206.41116-1-acme@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261210212206.41116-1-acme@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10/12/2026 21:22, Arnaldo Carvalho de Melo wrote:
> From: Arnaldo Carvalho de Melo <acme@redhat.com>
> 
> try-install-man expands $(DO_INSTALL_MAN) in its prerequisite list, and
> the "Please install asciidoc xmlto" warning is that expansion, so every
> make that reads Documentation/Makefile prints it, 'make clean' included.
> Twice, since the included doc.dep makes make re-execute itself.
> 
> Move the warning to a recipe, so it's only printed when try-install-man
> is actually built.
> 
> Fixes: 31f6be65e08d2cbb ("tools/perf: Fix double/triple-build of the feature detection logic during 'make install' et al")
> Cc: Ingo Molnar <mingo@kernel.org>
> Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
> ---
>   tools/perf/Documentation/Makefile | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/perf/Documentation/Makefile b/tools/perf/Documentation/Makefile
> index 4407b106d9772b32..58eec097324287fd 100644
> --- a/tools/perf/Documentation/Makefile
> +++ b/tools/perf/Documentation/Makefile
> @@ -202,13 +202,19 @@ do-install-man: man
>   install-man: check-man-tools man do-install-man
>   
>   ifdef missing_tools
> -  DO_INSTALL_MAN = $(warning Please install $(missing_tools) to have the man pages installed)
> +  DO_INSTALL_MAN = warn-missing-man-tools
>   else
>     DO_INSTALL_MAN = do-install-man
>   endif
>   
>   try-install-man: $(DO_INSTALL_MAN)
>   
> +# A recipe, not an expanded prerequisite, so that a build that does not
> +# install the man pages, 'make clean' included, doesn't print this.
> +.PHONY: warn-missing-man-tools
> +warn-missing-man-tools:
> +	$(warning Please install $(missing_tools) to have the man pages installed)
> +
>   install-info: info
>   	$(call QUIET_INSTALL, Documentation-info) \
>   		$(INSTALL) -d -m 755 $(DESTDIR)$(infodir); \

Reviewed-by: James Clark <james.clark@linaro.org>

