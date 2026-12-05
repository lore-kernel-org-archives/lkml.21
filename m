Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482851;
	b=vb1iL24XSTgufBpERU8OXlvc41duycCMX/sDGq4fXdgYSI6gBODVzVfANAih3+UfW32R
	 O6j9DrwYge+OyPUs8kEgXHPMw2bQ/oRluQGhwQYQzfEDGp/UWWS6lQ6rKPdMS1oobMydW
	 sNG6PCJDmpjVlZYgiWTrHyWRID3Z6kjJ0eA6nUrvmpcS3tdFO8BeyJTmigbELAcHvd1MM
	 KMGjo67261wfCITlnVgHGiJkNRSbh25Jq985Abt25sYCEkHBLORWWqfA5vuwzxgybLABt
	 RK0IJZEQUGk3M0VQN60NuKxjtDAbKwMlLY9Yo5sKxScYs7FQRKJ70lFqCh93ueTJmAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8R3jjxupx5dQDylhgsWSkoFRXyLPHxdqUSZ71k81PKU=;
	b=zS1vhwlCx9fRYOv+klecaGrPLlI/zqLaHygQtHivTDbMe8DxlIk6I9F1LNml8Z8AFIN0
	 0YOuRhEcGxuDd+45rrnmYQtQQjyjuDM0TiQb2dt7kUNix+11IEQcIO3mJhfwbcAwz0LTO
	 pxkx6wPR+sL3PtItJzcHTjAnuQWROqndACclPq7STeEeUI6YChAntz9a5oscyftG4ZE1M
	 Ad81FCV0cVycBgLza7L6fEU85LmguC0mjhpcbq1O0TEDUHLFzexfHCd807vbcADdbcSk0
	 BEDtDn+3kLIKYNPOzAPfFcrTqo18YX4PuHFRCzWjWQKaswWw1SS1S1vV67fb3yx1CKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WrqhxBKM;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804E3606A332
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 804E3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WrqhxBKM
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5545be0390so13300266b.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 07:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796482850; x=1797087650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8R3jjxupx5dQDylhgsWSkoFRXyLPHxdqUSZ71k81PKU=;
        b=WrqhxBKMMrSgiPIeqJRsUAQcRfU/Xnnh2mgNFfDr6FC+8/yISSvoB8vjI4SkvvHI8t
         wuR15/oOWZP+n6/hoJfx1DCYpeJDG6rvehiNnu2vp62hhDHnRUNh2fje9n3xfpbbrOeu
         033VIg6z0cSHUtNK45j0Msk4FHPzSC7+Tv/hic9pt9N3YlX0kHVMcaOKocEwobbUIJte
         cE4j76lEseXRKBY6xXe0BIAl7ApQIJz2e/51DG9v4bN9lMAxDy5Fd1KeczDXiC5pGSZz
         jUKurUff9SadDkKvnmqMQ8J7f6g7hG9B12+q475lkurvdUtM7xM3Jjwo9YprtBTmO+ej
         77AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796482850; x=1797087650;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8R3jjxupx5dQDylhgsWSkoFRXyLPHxdqUSZ71k81PKU=;
        b=o2pDTXAbAUWuYqvvhQ+jM+jk3xKkkqQH4lVr2HKYU4UG0AXHLIXeg4GsOB3CZtb0L1
         Lq0ssI8LjdUfVKeXBTmQ0eHcye48pqAnFNLwYAk4h0fQm3mewZ0AlvCjntAjN7vLlVVo
         WisZMKn68rpmkVQcFL87ma4NKUCAZ2lK+Dx71S4Ky9o2R8r++N+P3spnZtBZTChtU0M5
         Ph9CJxYxU6GGkfmtV+emRdMrveTOr4tmQoCRrJYuy+SA7AXEKLcljJd4gaSI7e/jE3gj
         Z0ehAigEvyRIzrQCcg0yeDe1So1vjH2GxwW7l9zU0E3Di8dAXCHKJU4A78MAZwLAOdTQ
         o4KQ==
X-Forwarded-Encrypted: i=1; AL+hErGneapUG1TjhqN+Hu55AfEI0GeBETwkwjOzTL+YSsr+9+VcRIIQ4V2fgHNgHe3TkQvvoL0a3CkMO/Efpgk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPRp5z0n1V8R67durQ2KA1QakgNCgqPCgKP1bgJ4wPJxKtQuDP
	tfidNYlrLdXQ0TLVhBKrQyGiDJZxhYMNHHHK6rMnWDz2uNFzI3DhrJnmzw+h1tlOMA==
X-Gm-Gg: AZFdTZdvuMCuWbjv3p3Y3vQDFgCkM2rgzCx9qJVAPaQRaZ2u5IVbU+E4jQPzQhkSuF7
	vq5QKOubF09l9Veap9V//nJXB88l6nE01zFTfTQHMSNDGbzOLPFMBqmzoyEOlYsaw4vNt5+o6cZ
	BfhDwCbLKLJhOpWZKVNV7jXUHFHueLL83n22JZ7dYo15pTP9/1J7W+4kiZOdQfzIvgGbng3+bDk
	CAc4sEhGdvxXBES7+WR1DKtHTHOoY6pmyY6QYBNO0jw0tcIZAtiXb2BDR7jPG/r+yFdmLEj9lNd
	iTaG7vH1rxbNVYY8mfn4P9X2W/ZzbVu5ArcyTCRp13u0QGQkboK7pWbg9fM6vKFFzT072rW51Kv
	93oXI6EO9c26v1CJUg+kejOjfQSyDKMidO9j8chsZlQj6gVekScIqOtA6rfPjlY0R7uMy0CuEaJ
	jOSpXmzaGBBHzvcNb00BBGsOn4sgJwA5IOdUGcU79ye6OG0PpfCTkDPHMbaahxovfqgIE1ZvCM3
	fmXkt+DOtNPZb4xpBZQnTg7E2RVKTKDtzYzE8C/wXHznnCH6jclpgoeoG29iT7AYe45QaJT5BqV
	DHmM/J42vLZA+lelYXnvpWzvkPvQWe2YXYjCJQA2d3o1jkuUWdKMstcz1eDfc+4GUGik0IUbSlY
	ntxI/I/6Ew3TlTCS594aCBG5f7ySg2e624UT4Am7XDpjcIpV00krOxyObgR4L+hDUM608w2k4ZI
	i2nCwVm+h7MuW7vJWHro72ktMOR3G83g6XwSZQtrGGeiALO4tnsKu9QvGBPtKapLaFruPTeVyIX
	887YjYb6zt0rMy8pvHdo6Nge+66Ce+e8Z1fCmnVf7PV+GigNdUUhRhGDU11GcqGQmDBY1AQRpIE
	A+OwsjvDThGwLPedpLzr7gBd/HCAU9aKaRjpPMJltl4R78gP7w4LuHHgksVpX1M=
X-Received: by 2002:a17:906:9f8a:b0:c4d:31cd:9dec with SMTP id a640c23a62f3a-c526246ae20mr328645666b.30.1796482849852;
        Sat, 05 Dec 2026 07:00:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513575.dip0.t-ipconnect.de. [217.81.53.117])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3805a6sm252900266b.28.2026.12.05.07.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:00:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: robimarko@gmail.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	konrad.dybcio@linaro.org
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
Date: Sat,  5 Dec 2026 16:00:47 +0100
Message-ID: <20261205140000.cpr4-unbind.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201213534.343361-3-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-3-robimarko@gmail.com>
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
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 10:34:15PM +0100, Robert Marko wrote:
> +unreg_genpd:
> +	/* Clean up genpds */
> +	for (i = desc->num_threads - 1; i >= 0; i--)
> +		pm_genpd_remove(&drv->threads[i].pd);

i is an unsigned int in cpr_probe(), so this loop does not end: once i
wraps it indexes past drv->threads. Any error from cpr4_init_parameters(),
cpr_configure() or of_genpd_add_provider_onecell() lands here. An int, or
"while (i--)" from num_threads, fixes it.

> +static void cpr_remove(struct platform_device *pdev)
> +{
> +	struct cpr_drv *drv = platform_get_drvdata(pdev);
> +	int i;
> +
> +	of_genpd_del_provider(pdev->dev.of_node);
> +
> +	for (i = 0; i < drv->desc->num_threads; i++) {
> +		cpr_ctl_disable(&drv->threads[i]);
> +		cpr_irq_set(&drv->threads[i], 0);
> +		pm_genpd_remove(&drv->threads[i].pd);
> +	}

An unbind through /sys/bus/platform/drivers/qcom-cpr4/unbind, or rmmod,
runs this while qcom-cpufreq-nvmem has the CPUs attached. pm_genpd_remove()
returns -EBUSY because device_count is not zero, the error is dropped, and
devres frees drv->threads with the still registered domain in it, drv,
the MMIO mapping and the vdd regulator. The next frequency change runs
cpr_set_performance_state() on the freed domain.

> +static struct platform_driver cpr4_driver = {
> +	.probe		= cpr_probe,
> +	.remove		= cpr_remove,
> +	.driver		= {
> +		.name	= "qcom-cpr4",
> +		.of_match_table = cpr4_match_table,
> +	},
> +};
> +module_platform_driver(cpr4_driver)

remove() cannot refuse and the CPUs never detach, so drop cpr_remove()
and do what rpmpd and rpmhpd do: set .suppress_bind_attrs = true and
register with builtin_platform_driver(cpr4_driver), which has no module
exit. The platform_set_drvdata() in probe then has no reader.

The APCS device link added in probe is a managed link, so unbinding
qcom-apcs-ipc still unbinds this device. That driver's remove() also
unregisters the CPU clock device, so the fix for that path goes in the
mailbox driver.
