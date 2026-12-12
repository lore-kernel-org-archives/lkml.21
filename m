Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089933;
	b=rHFtVhEfLh+zMqo8u9Fqgc/xltLbblkcqaXh/6NRFBHtsauLGcuhZTpGc7AXG2Kb/fed
	 FX0kCh0fBZKSiAdduEw4v3NowyIE4sIXYwp9heQsUyQXGlDq7EFVmQWjHx0l/x92HKSNn
	 D4FG4T1Acgn6KH9XZTk+DrC8oWSze7ek06VIrVMNlsMOaTQc/+FjqpjxyV3qKDjf4dVhS
	 dWzI7QV9/7dYywsiG148LALtGbnCqxLKtZjAasL4faYKoY8nk8pzhqlxFhT5pa7OWlWgz
	 FcA+8HWXKeA1b/EAByFJ2OkMCGXqNEgkXMx96/MHsYRSqBdkGF/EDsLZSkN9sQoCq/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=THE7+oufxc3Ki1u9Svt5/B9dk/4E+Pva/QvqVrY3NPg=;
	b=Fb1uUwn8cxUyMrltyT0XM7k0foGq7MCUjM5VZL8DNs3ie1dDiojmO4sdnu4Qv9Xepe3S
	 dcyFV394efW5jpPoy2KmjRrU8AZw/08wVJO4LccRXJefM6ys3dmQgiy0/6rHTJoc775M9
	 DHrXZhcaqkzRNo3rqZVRkCHb4JdlghxhSRiGPeBDhHLHdykih5eMl3RaXr5OhZHwhktX7
	 YoUf/bGvlphUNTlp1iieM6JBVrr7I+rmHitmgthh1zouEZ+0wByfxgtsobgljPiJnzMkd
	 rVThlH+sltxePC/lo5rlxMI85f/kEIN0C4eV+e7impHBZp868lm8kK3MlKn2Q8tUeRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xzyrib8d;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16538606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16538606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xzyrib8d
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso1949865e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089931; x=1797694731; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=THE7+oufxc3Ki1u9Svt5/B9dk/4E+Pva/QvqVrY3NPg=;
        b=Xzyrib8d7XwV8DADwR9yAE9T1CdZWDA0KMUj8RNhzdZBUIoycU8mCv+fa5FbK9LI4Z
         lqeSbdUjvfDiUprEBUN8moeddsxBKUOayaXrfewRMjuclhKhF3JPDZkWEJE3iRGcKMtu
         9q/Abj+qorxrdg10TZOA23Ka8ld+owMWWa0Sg1CPq82bny91KmOmFPzOgiSywZjyXI7p
         OUyb/0pQD+BAUwb7E1+6tsPowToOLlSpizNLGZtgUuQWlS86LII624ElbmfAWKzuvZJw
         x6GAtDMEQf6m/1DOaDk0a5/zuwqrQrtETba65n9tglUIqkk4yUasnf9GQReX4YKoFFn4
         Peig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089931; x=1797694731;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=THE7+oufxc3Ki1u9Svt5/B9dk/4E+Pva/QvqVrY3NPg=;
        b=cIjm4+BR+Z5C404JevGi18Nf7yd325OAakka1L8JQe2YReaizRmvAW8FZ3sovwe8Z4
         LgJfrH5UQ4ufmP25Sez1UB71pWsaW63bphU+w6HKjnJp31vtuGzrsoKPCuQoKFklB+zL
         EuenNUldXttvM7wYOBwi/28uv1VbEE00s4dXQW3r99c6y1fbre5BhsOPvcnLNqvqsRaB
         NmOYpcdsGDEJF6tas0/c9LkzXZgm8u6dVLzeYHoESp4uw/ZBF0wrXNkUC+yWMSvAmtuX
         ggrxiTdAOQ6RrKr/P2KnAvwPU9PfvR+KcWaCe+bSslVDm/8VPwt8xFuXhMvDesg4oZx8
         akfg==
X-Forwarded-Encrypted: i=1; AL+hErFRQZcN7L88J6KVrsul/ujAy97u7nYWr1vdNgm6YaUllCfqdVBJ6hq0+MkVKQ+MI4GE/psydiHKW7m4omI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JSZIH/kZjt4Vp+i2Zs0a5OIyNtcvMlvpGROl83xLQX9xUSJKx
	sIrmjBtq391YIHnQORNHUBWseJ7loL4523oSurcFyI6JAWfoaJViC20=
X-Gm-Gg: AZFdTZdBvOFT0GC/YV1LjGCpYnpn1axHJhUyyLqXGPkh9Y4mQP47HzcsQ/394jzday2
	vtne8cilE3zRoyVZOAVQ48rmm8O3+g0XZ5g0JvK0KjKy9v/7BFn+ffks3R8D4bLirvkz9T8GGKi
	uJX5Nro24f5OxQFTxRBy3w0EtdLK5BBDNmL40HzZbkdWReVXhx8aTePco/3qeyQRDxzpEQz4QjN
	hAmVk7PomrfLFW5PgzJv8GX9Mt5urSwDlTnnNUUUcv6LoGIlInsp/rD2IO4FCrNQQTzOvsCMlNX
	+JGemgXzsUKDv+VsZlEqBS1o9i2stXcg5k49zbeizTD6T/L33ym/n3XKcxSx7jnqR8G0WJm5FoH
	ZMwEoTmikLEEtCCzm0RUCDj2hWE14q+jHoVpI7OQeuSYQNqdBQ1ufEgX7/4CLYzrFTyFszYLLep
	moamby8elXBRpj5vSB1SJ526HIsUUGFPjJLPUHB5Cwz8Do3FMp7nCRgGuNfv3VMo5FBRPhFqnq/
	96SnhsyK2Nrl/lVfQq/AvdikrmvZSgBCy/GRPLnIkIoyFJ0EQEFC8UwEcbNlE9Gq1kkHV2qbgCW
	DZRKdIdhs1KxPr6RRz536JJzX44Um7PvE+mXs+Vggk+fQqOdnqymbnJL2pYV6fCQbAn1zBvLHoI
	x3q18
X-Received: by 2002:a05:600c:3b0e:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bc34d44daemr37075265e9.6.1797089931515;
        Sat, 12 Dec 2026 07:38:51 -0800 (PST)
Received: from localhost.localdomain ([31.223.2.198])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm97478405e9.10.2026.12.12.07.38.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:38:51 -0800 (PST)
From: "=?UTF-8?q?Habil=20Eren=20T=C3=BCrker?=" <habilerenturker@gmail.com>
X-Google-Original-From: =?UTF-8?q?Habil=20Eren=20T=C3=BCrker?= <habilerenturker@hotmail.com>
To: habilerenturker@hotmail.com,
	bhelgaas@google.com
Cc: andriy.shevchenko@intel.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	mingo@redhat.com,
	tglx@kernel.org,
	x86@kernel.org
Subject: Re: [PATCH v5 0/4] PCI: Add pci_power_t helper functions
Date: Sat, 12 Dec 2026 18:38:42 +0300
Message-ID: <20261212153849.9897-1-habilerenturker@hotmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128120858.8737-3-habilerenturker@hotmail.com>
References: <20261128120858.8737-3-habilerenturker@hotmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Nov 28, 2026 at 12:10:10PM +0000, Habil Eren Türker wrote:
> This series introduces helper functions for accessing PCI power
> states in the Power Management Control/Status register and
> converts existing PMCSR accesses to use these helpers.
>
> The helpers provide typed access to the PCI power state field,
> including extraction, setting, and comparison operations.
> The series also updates the Apple Airport reset quirk to use
> the new comparison helper.

Hi Bjorn,

A gentle ping on this v5 series. Let me know if any further changes
or adjustments are needed.

Regards,
H. Eren Türker

