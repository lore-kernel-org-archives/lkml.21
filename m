Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951479;
	b=3EdVzpN3xLZmGwaDX1iX9VnvkjIc9JG7t/5FbYjvpv6yCx2q83UvQDJzihtnnXOnd1IL
	 NuNabY3j7JUGgpztX5Art+l9z1Cb+1vkhOFH7nmMfwdlXNcAUeZuzEuIL03gawFQ8AF4I
	 ugN0KHSvD0Ya7wmjP8aeab6xO0e9mmADCDEkG/lnjMVLZVAAaUWHhNvjO8PlMtb/7mvXa
	 UKpnrTxi1aUL2LIPlJRNnatOP9DWDcGTjyYWlKG1PxBl+aag2nTRWO15HfpfjRblb1DtY
	 55JLFRGZQODAslfai6PuLQjM6CtAB+W8P4R+hCuVAfJMWb3na0r4hDdPDhMhLsPMMfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951479;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=FV5/6E3Hnro+RymNNKSYYlaJvNgAJGVH1Gt9gmV71lk=;
	b=hWjV1Dber+4cRhsoQM9aAq3O+fHFtZf7cbEUYuXEJfPWIZ4sCYW3AK/aXwY/EPhcYz6x
	 iDHgYHUVZIrzh+w5uTiPgd5QIa36E/754PS5kstqzWI3r0PqVSuGsdbOcneCWUymw/c7s
	 BidC7MC+k8PkarOkzU8LaAUaJjCw1v2v/qjICbqUrTpXG2I0LZ29rhnJcfxWv9YlQBbRx
	 LeJUPxNUpKUzOtVplr7vTh8V/LHQQo1GUpdOz455rZL+GfXD4lvIXPAe0UEFroNqPVSH0
	 k4Sgp6+ZGmgGno1PssbFuiB6PEVmOY3N2APC31d/K4tiwuSamlQJUIH+5uHxZoUWvAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CD+BpD4T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CA7606A333;
	Tue, 22 Dec 2026 14:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CD+BpD4T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045C21F000DC;
	Tue, 22 Dec 2026 14:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797951479;
	bh=FV5/6E3Hnro+RymNNKSYYlaJvNgAJGVH1Gt9gmV71lk=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=CD+BpD4TpRJbV07723Bp21X7t6ZFEot3DAts4nQ6ZBd+oriSj0KTXix6+bVLVFGS2
	 9ZPuenL5wvZSS3VQftghiIu7Q3p3IJ1gWMRi4OeV0RhqycPOmt3FSU8V4MU02yJWP6
	 jYMcH1hyMUPrVPJJvDICwbyH/6d5TX8jzunFdWfnZBQU7A7+qPY8r1w2p7ywtVhXiH
	 kwzjQ/cffSz9x4Iw4CUp+tatc7WJ7LI1tly5w7esU+Vzo4GDqoJEce5S3ukTqLt5Nr
	 7C5xl4fZ/4gzStLoJ0PL4yVvYCzB6bvNSv0vxX9catsBGDClnHm+P1BVUAScqFj5xH
	 RfDgMe08NESBA==
Date: Tue, 22 Dec 2026 08:57:57 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Nancy Yuen <yuenn@google.com>, Conor Dooley <conor+dt@kernel.org>, 
 Avi Fishman <avifishman70@gmail.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Tali Perry <tali.perry1@gmail.com>, Stanley Chu <yschu@nuvoton.com>, 
 linux-kernel@vger.kernel.org, Benjamin Fair <benjaminfair@google.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Jim Liu <JJLIU0@nuvoton.com>, 
 openbmc@lists.ozlabs.org, Tomer Maimon <tmaimon77@gmail.com>, 
 Patrick Venture <venture@google.com>, devicetree@vger.kernel.org, 
 =?utf-8?q?Jonathan_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
To: "William A. Kennington III" <william@wkennington.com>
In-Reply-To: <20261222101842.848164-1-william@wkennington.com>
References: <20261222101842.848164-1-william@wkennington.com>
Message-Id: <179795140022.22341.11180704615828232090.robh@kernel.org>
Subject: Re: [PATCH] dt-bindings: soc: nuvoton: npcm-gcr: Add
 nuvoton,disable-gfx


On Tue, 22 Dec 2026 10:18:42 +0000, William A. Kennington III wrote:
> Headless NPCM8xx platforms that do not use BMC graphics need firmware
> (such as U-Boot) to lock the host-facing Graphics Core off via the GCR
> Module Disable Lock Register (MDLR bit 3, GFXOFF) and skip selecting
> GFX_PLL as the pixel clock source.
> 
> The host-facing Graphics Core has no BMC platform device node in
> devicetree (nuvoton,npcm845-gfxi only describes the separate status
> snooping block used by VCD), and MDLR is a GCR register. Document a
> boolean nuvoton,disable-gfx property on nuvoton,npcm845-gcr so a single
> firmware build can serve both graphics-enabled and headless boards via
> their devicetrees.
> 
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
> Notes:
> - Companion U-Boot patch: "board: nuvoton: arbel: Allow disabling
>   GFX via devicetree" (sent to u-boot@lists.u-boot-project.org).
> - YAML parsed cleanly with PyYAML and passed checkpatch.pl --strict
>   (dt-validate is not installed on this host).
> 
>  .../soc/nuvoton/nuvoton,npcm-gcr.yaml         | 24 +++++++++++++++++++
>  1 file changed, 24 insertions(+)
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.example.dts:46.41-50.11: ERROR (duplicate_label): /example-1/system-controller@f0800000: Duplicate label 'gcr' on /example-1/system-controller@f0800000 and /example-0/syscon@800000
ERROR: Input tree has errors, aborting (use -f to force output)
make[2]: *** [scripts/Makefile.dtbs:138: Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.example.dtb] Error 2
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/builds/robherring/linux-dt-review/Makefile:1711: dt_binding_check] Error 2
make: *** [Makefile:248: __sub-make] Error 2

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261222101842.848164-1-william@wkennington.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

