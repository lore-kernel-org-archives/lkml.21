Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057887;
	b=sUXi6W5Sgyk3SVjyNegCR0lGnfbQCIW1LzG8MlD3ceeZsUfP/3W1Zy759vORKd3/jBEd
	 3FsBC4coHmBSKIAb79bRNjMyBSwPIH0x8hx0McSnd4Aw00TrEVcvPPbcfKA4pTKH38p0e
	 kz527rRhg0RgjSDLvr8x/jEC7iXRlqkXY6VR8Y/mzEM3HMwey/1NoGkLlqWyNIbZx/BdM
	 dkUkHhOdF2mIPNgxXeuHqi8+58btjxYzZUXtO0CXnYpyZrpPZjtu8jz/uxkZKUq+uWlUZ
	 lfFAVQ0063GbV8ib7xbs9EyVVTThKMX89Ej6SrsPX2bN0E7qEaPe6N1blLPtu6/t4qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UG/mX+0hz7yD2AG3UP+0Viz6OuwELPQZjPuC83PpaE0=;
	b=n1KOJ9EnfY70LyuB30bYT+latcvqykjYaxZ3nMa7p2Qob+VsbFRw63z3q8PItxkfvXsP
	 w9qmA4o9fiMZjsBhGevMgMjrdiEz0U44rFWGxSDnBels/7AZlalo3H4frLgV+gzI2Djkx
	 Xtv6CQ2oQ7ES4saxARSk+IoNbMRgHl2MusFHziuCchnpB4s/c7PXqrN+VJOrvpVg2a1Id
	 7Imbj9PZovciZL8RHL4hWVqAi74paVLlDob7/dRGQsFo+lHiD8JjofVl9tHrNahJ+u13s
	 kr9mYv02HlDkMqYc+dTI/vb4MAsqH38n1Ms4cdlS2vZEUwqdlY96UgS3uaF/avhi5UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aso5Q5AT;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1E0606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E1E0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aso5Q5AT
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f14f9d6c29so28627f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057886; x=1798662686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UG/mX+0hz7yD2AG3UP+0Viz6OuwELPQZjPuC83PpaE0=;
        b=Aso5Q5ATZWom1KLfkj0GZjbpaVcycrIK2kSscxRGY7ZPikt/IWhSDHnc61Zd/B+hFP
         eD8PeZygPpBWtz0KdEeyS6WwQyoghmY6BAsxc5xHeMqpXHM9H6OiQiYi3oESpVFO1kLg
         X+5RTxTYON/rzMqiMC6mINrA4TqUcVK2vYlZupyJL/Z9sb4DziuhadiEZVLTAp1W+sep
         TGkm1KClH2lrGpvQF+QmVPY3itXKbhjg/+DubgxvC9KV0eSk58qYWCY1K0N8EjOn/rUA
         wV8aH2mI3Ockb7A11GGE5MMyAGfBEZ0ey342Wbu9F4VSJubAp6emqOR+lcZfXaCACvsH
         SDjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057886; x=1798662686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UG/mX+0hz7yD2AG3UP+0Viz6OuwELPQZjPuC83PpaE0=;
        b=i9NLLmf3VnqV0T5k6o3diZge3AGKH4BBqYOORZavks6BSh6FKJqn4jMy/bHsHSQFD0
         vHicFJ1z+GfnNEI5tsrwayNUU6/4BNQbbEK1PybolLMAsyV0z9WxYBMmSeS2zWfzYANz
         ZO9wGFLM/Ncsy5LHTjpcOfscVp76Wv93Of3mihaLk6X5K/qCsAuJwRLe6Wgkt9RO4Jdd
         i0JPZ5GWWxgpeugLdLFUUkDDiSVEwzSI0Zq2HrlY7EC05dilA1hn6tqUDJytE1d8oD1X
         I9hXeqBUTk4CK1LqP6flAB2e/uj29RvTV8DYVzVynZ2WR4D7yrRp7LC84Xa0d1Kv6cLQ
         WP5g==
X-Forwarded-Encrypted: i=1; AL+hErE9ihJ4OryIcyo1k8rg3+i+4dw1QRVYepVn0zX14DtWYIsdTlN73+shtneyBWOK2StFQ3MhlERoodvQw6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOuIPE8hhVf9hC1C3M6VndS8qMUF2AYA6nOd9OP0NqRyUZeqCT
	sfW5RD9KQr4Y107b5fuAnaX/Fu547Iw8NVq+mbZp6JTX7d+fmb0P/Uwn
X-Gm-Gg: AZFdTZeDikN+rVUpM4bPAjJogRRcHGhsuctqxW10446/3GpVgMLg7v+ND6b+yMB0lPp
	X3elmS1ZH2CfAWASa0PFPDLxSvVtcbrsCyBGlz45Ja3tFq9WNstPbUnGc4mrZmXzJiBHCNj5SOW
	VeHwWpS3ZTHbEaIgn2qYbxJgo2k1qL8y6SS98n3G5Z69ud/9Kkter+dlNvdDK+Eu877w0Lq5/px
	eWzcBSqcNwwB0nWdRcyyu3jpxB9/ovHeB/hT7gAV/CIkYfqQGJyWKsOGJFdrWIKTsGAoDVGCCmd
	ldUBrJxzlhcuEqoXqXXGpj1v5xczZhnOt70+YyC8NP6VLhViJOpWKEcELcyHpyFABCyNQJp9f0Y
	xsFF7DYjaEq0mjiC0AkpPI/CgTTAkwUUHrzfnpJkiSaye4dQqgn9UQR1baaCQHvoN+6IWkQeGb0
	GjHqctiEZ0th/rHFYXmbVSJhc2o0zUh3U992cbMmr2JHiJkMf971c7a6Gp56uFBiBU/fLyy1orN
	K4QgkefPgMSb7zylCfR10/1f5eVzqymnYYeC5NcnLIekPbggK6lpaVpe7521h8pWI5H9A3bQMCl
	u6qTapPTls6ezpUbeCPTd2hM+MKf3bJwaRr9JsTPN7t3d63y/7hrtzrs6bofffiSRL1obgbIhkN
	7BiBvePA7zH7/Wkr9EFreWpjM3lupJDlv01yGEsQOEWbPTCNvTEexZGZsbZnRh4ENsSq1uRuVnN
	SWF6TmBdmrGAnBclJL3/XUY2mGVT72XrGWbciwOS4OI5eCxgxoIj7sKZs=
X-Received: by 2002:a05:6000:40dc:b0:4ef:e4e8:324f with SMTP id ffacd0b85a97d-4f00dbfc82dmr11995512f8f.22.1798057885560;
        Wed, 23 Dec 2026 12:31:25 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:25 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v3 0/7] Add APSS CPRv4 support for IPQ8074
Date: Wed, 23 Dec 2026 21:29:51 +0100
Message-ID: <20261223203117.1652562-1-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add APSS Core Power Reduction v4 (CPRv4) support for IPQ8074.
This series enables CPU frequency scaling on IPQ8074 by connecting
the four Cortex-A53 CPUs to the APSS clock and CPRv4 power domain.
The SoC ID selects the Acorn or Hawkeye OPPs.

CPR uses the calibration fuses and ring oscillator measurements to adjust
the CPU supply within the voltage limits for each performance level.

Dmitry Baryshkov's parallel CPR series[1], provides also CPRv3, CPRh as well
as GPU support as well, those are not provided by this series.

Tested on a QNAP 301W (IPQ8072A) with linux-next, and in OpenWrt with
multiple boards using Hawkeye or Acorn SoC models. These tests used
the earlier one-cell power domain specifier.

Changes in v3

- Link CPR to the APCS mailbox device before accessing its regmap.
  On removal, unregister the domain provider, remove debugfs entries,
  stop the loop, balance the regulator enable and release the IRQ.
- Add a separate cpufreq patch to detach the CPUs before CPR goes
  away and reprobe cpufreq when CPR returns. Keep Viresh Kumar's
  Acked-by on the unchanged domain attachment patch.
- Track voltage and array power mux changes during a transition.
  Restore the previous corner on failure and the initial supply if
  CPU attachment fails. Save IRQ voltage votes only on success.
- Keep fuse adjustments per instance, validate oscillator indices and
  register fields, and widen timer and quotient calculations.
- Report the actual loop state in debugfs and propagate errors from
  regulator and clock lookups.
- Use #power-domain-cells = <0> for the single APSS domain and
  register it with of_genpd_add_provider_simple().
- Distinguish QFPROM cells sharing a byte and correct the size of the
  third oscillator selector.

Changes in v2

- Include IPQ8074 support in the initial driver patch.
- Move the fixed fuse corner mapping into the driver and use a
  standard OPP table for CPR performance levels.
- Apply fuse revision adjustments, interpolate corner voltages and
  honor the CPR mode selected by firmware.
- Handle dropped performance votes and release resources on detach
  and probe failure. Register the shared IRQ after controller setup.
- Include the PMP8074 PMIC on HK10 before referencing its S3 supply.

Previous versions

v2 https://lore.kernel.org/r/20261222191825.1086039-1-robimarko@gmail.com
v1 https://lore.kernel.org/r/20261201213534.343361-1-robimarko@gmail.com

[1] https://lore.kernel.org/r/20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com

Sashiko flagged issues in v2. I used Codex to help review and implement
the fixes, check error paths and prepare the patches.

Signed-off-by: Robert Marko <robimarko@gmail.com>

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

Robert Marko (6):
  dt-bindings: power: document Qualcomm CPRv4
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs

 .../bindings/power/avs/qcom,cpr4.yaml         |  148 +
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    1 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  222 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |   48 +
 drivers/pmdomain/qcom/Kconfig                 |   20 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2383 +++++++++++++++++
 7 files changed, 2823 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.56.1

