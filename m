Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031374;
	b=v2CDeFjKmuTXR0ZdUiaVwM094uukZxCn1s8/EPMI2gjqAHJJX74YE9xhHdVNg42B4VQI
	 ij46EKNPnD1lbV+qPBCGTjl1IT/A+GOQ0Nbu/778zTY/aokxjH5YNJnlW0W5VU7LO4DqJ
	 fsjisAJRfegbu2wBMbjzUhiRD+TQvE9BX/lr+zy3ePLmjOo2n5l2KesF7Osvh7hvcjK9G
	 xcciQPqGtBo4MMpoNHnX1i4pW1zQ5L96KG79F3SGQlpboU7kqkrLG689ODavfDADMzwsh
	 oPHtz9QSTM77tkKBfQCU6d947UFZ23oTPbM6fbYuJk6tCOW5z+mq3MWMFppabTj00gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031374;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TYsKOO2QHQt099/yOeUU+Fn4xGgs5m9AUVLR6TMleJE=;
	b=ZaHLSh/A4KrMARVWT4uLWa4NNdXwQ/cHXDImeKeWdkoOMg8o1TezKhiqg9srSIwb+zLZ
	 eZvrr++1ZDErBf4B8eXlhc34RzKropMEgYaQJw3HXZXzqg7rRBpO+in/tD99JIqyttRRW
	 ZvlVAfYqlDH+ZluCen4aKVyFkqnCRAKw8PgtXUD9WC9zinNBRanSbYWhKtDz+qFErqN1M
	 SYN/S3M2eEjQW/pyIvoAxzLWfyRQdV/8VmVdD+ge/I/joHKW2oRIJOs02kwOQaGv07+b4
	 tsEPIVsg4698Lo9f3c7RVvYNum43ZuPDzfqPoQ7eVYk8l0L/TdPSbTExtrrw2p7dozw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D07D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D07D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so5582135e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:09:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031373; x=1798636173;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYsKOO2QHQt099/yOeUU+Fn4xGgs5m9AUVLR6TMleJE=;
        b=Ely4WApM/ENGANroJnPmmXSeWpVFZx1ISiMkeDh87kGJhUV45CeLw1u8CqI/RPBuo3
         F0uxS7QNltTDQxbofH3fgk8rn8yu0A2BlxD1RGoSS+xL3N7k0un8KMXfqSyr1S5oZnmH
         QKFKHZ6NeZRDCyHaj6n86vkT0P6llLZaBsXoIMHShpjYm91kluiEulds19r05PKqB/fd
         SFqsIS96V6lBBSvDmGrexcQLzcK3ERoHhVgtsPgbYG5dSo58UErRegu4J3cAri+CopTq
         SIwPXKKgYrY3PRBs8m+Y06ZfooF2icRWR3J7HapgzE8khYLquiZMFGAYsi/tSsfWu4iC
         RHUA==
X-Forwarded-Encrypted: i=1; AL+hErGX9TCDFJEoLGbiF21ILcSX5L3TEx7S6ihN0eSadCfNfPoZZi40Ye5Y0G4ZgYo5XZzGYsPcQnDaIPxMEeM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdxzVMHzrOmckg337nPJ/HGNzSBfzSwHZ4Qe+cB1VxmiZI1cKe
	vmdM+e3KfMf+NNFRweZ9Ini4iIqJm8OCEWDb7hPSI9xjxj65U1uWFV69
X-Gm-Gg: AZFdTZe8iQ0hBsCNN8V3WuQjW+IzlUK4mj3miocm1SHOLDeVev3aSlHjAYRBeZ0IauS
	bTiar8caQVBUySOyeZEqTHVxGyJ6u5IZuAL11J9jZ2QHvhCqqQ+glktRhUHlveMh4SfeG9PgeDO
	KaQTguWQfl8NjOvnjnsj5V74YRwQDlV9pYy2+MxAdunqGApw1wjoP4KYDIEYOaeQC/D7TVvSdWV
	2qx7SFC8U5ZCyKF//EdvObq2rQ1BPlvaH1qRJLJU3JsgP+psDnre/R3BKtCCZbBzPjdAXq+5SMd
	SG+BF4o2veFTQSZzfJK2S0Xd+DqzfAERYftlnOG6SPum+ZC2YukviQVhfpEp7qEZLBYZAgrVRq4
	T3rGQW2KVFSfuuSROaqSLRNr6hfeONG23k/u7k+CKncP3Scscx3XslVLc4c/LTm3WqkrM/18x9x
	hcn1wsjbdFyCJy2Yh14T2YmZHSYId5S1ynqKl4nF289t34dUzCUhsqLefmPmUXecwTyJWiapIPM
	ffNKcwXlDzIxiMbVVnDb2oKdH7oVyFH5Cc++4Gn7iUHZcJhckbQZ0G1x0LzdfCgZiypMEl+YNYo
	hXjmObibyC/syR6b7oof0mbmOjbUFHQv8ocVPEZfYUeyJGOxGYPDYTI8oFWuL+rgLELDtXSoIbz
	vqsYte+Yrg491dXURk/3l4Xp1j1oPFUPX7Qf38jorV1/Zng==
X-Received: by 2002:a05:600c:8b74:b0:4bd:c248:797a with SMTP id 5b1f17b1804b1-4bdcf88f629mr99358095e9.5.1798031372727;
        Wed, 23 Dec 2026 05:09:32 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm190787325e9.13.2026.12.23.05.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:09:32 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT v4 00/13] clk: meson: gxbb: let CCF drive the HDMI PLL and the VPU VCLK tree
Date: Wed, 23 Dec 2026 13:09:30 +0000
Message-ID: <20261223130930.1093677-1-tanure@linux.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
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

Hi Ronald,

On 22/12/26 21:50, Ronald Claveau wrote:
> Tested on GXL Khadas VIM1 HDMI.

I tested v4 on a Khadas VIM3 (G12B) together with your DRM CCF series
[1], so the G12A set_rate paths are really used. The black screen from
v3 11/11 is gone.

The HDMI PLL, vid_pll_div, vclk and the ENCP/HDMI TX clocks give the
right rates for all 13 modes I tried, from 27 to 154.19 MHz, DMT and
CEA, with and without the 1000/1001 rate (DCO from 2.967 to 5.76 GHz).
clk_summary, meson-clk-msr and the mode pixel clock agree each time,
and the picture is good in all EDID modes.

A small thing: the commit messages of 06/13 and 11/13 still say "Add
CLK_OPS_PARENT_ENABLE", but v4 no longer adds it.

I have no GX board, so this covers only the G12A patches:

Tested-by: Lucas Tanure <tanure@linux.com> # VIM3 (G12B)

[1] https://lore.kernel.org/r/20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr

Thanks,
Lucas
