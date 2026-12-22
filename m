Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951478;
	b=mrePvHbj88FxrX8f5RtqJQfQ/1aSut7d/Q07Jzv/gAPN3qt7JqRfI0XpwSviaT8IRF57
	 D5N82auKZ5bnZ2ZTaBFQrK00qMvtD4uzaRXN52OmT709SZTzFUsXcZK/wGn2rAE7Mqepp
	 1Imf4zab+zRstd5WnkkCoqxDuEhHpXB+F419Jm+xIR0a+s50znuPs3G9ajLwumucAAXgv
	 UH+p2hSCkXr1krlxbYRzjwUB2VE8yCo4Q56XtEPhu+4viLsB5YlrvLtSMWrB11884mCt9
	 ZM+e3xJXJ6gSQ6/R+YZTW7ihy2WaO08vlUC4CUBSQxy24u+PCSCgn06mxGEmhJR0HPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951478;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=e5iDcjPA0enZlHGecS7vGvVH7BaEPcCpZ3D+ECzcS1w=;
	b=0W7bg0WS69lZsoq/UXS1OP3qn+KIXT0Dt5yyu7xOQmnTSOOsOVP9Z9B8fjmryTDjsUcX
	 CHl9G3lvCdVn9CtjYOpZHdHPxOZDdBmBOz7ThEEk1kqLSoEWKpKglXx2EtkM3wTMVQo4v
	 y6iuLGy9dnEH/UfS+966j7qYzbttt37G95qYt1D456PSsCePaBtPfcNh1w5bBL0ufeJuG
	 uJH8+p87XY4nl3HJCFBH6V2628MnTrC+E93tTmi36KWVr1QIec1ORN9OZwdSC+P61gkGY
	 dvsn8g1m8BshvCzAhWy0Sio3YFGoeW0DX29MatkTjAdsYx6M6hZMxgdELL9JxgrFUQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gve+ZfXQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DBA606A31A;
	Tue, 22 Dec 2026 14:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gve+ZfXQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A9EC1F000DA;
	Tue, 22 Dec 2026 14:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797951477;
	bh=e5iDcjPA0enZlHGecS7vGvVH7BaEPcCpZ3D+ECzcS1w=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=gve+ZfXQUKoKZ+N1ah0s28LlCcodT+xh1vtjXGR08ubAbzGeI/44aAo8nuCng7KXc
	 UbwT2XJvWBHtM1vgdO/qg/j5765OoLu6SS7kI8KDlNEssT3Yajf1XhoTp0bz5xrnXs
	 0hkk2qYtp1xYF48ssPvkvl7ji2P/sN/UEm6zy/IiOR8YKpPCSMEbNC9xexJc1cAEj6
	 LGvoO4ZzQEP6Y6UfK/TmKgTcKwsB7z9sN4qA/IAt3XG2mpkpZ4A4pmh5ZNDDE8+q/f
	 0Y5YWzKlznmDeaYztcct8woL69ONT5WCLvo6IrO26X8cHq1EwAjOAZL01lLxnxjhAP
	 a6ixgj7qOYsTA==
Date: Tue, 22 Dec 2026 08:57:54 -0600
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
Cc: linux@armlinux.org.uk, horms@kernel.org, pabeni@redhat.com, 
 mail@tioan.org, netdev@vger.kernel.org, davem@davemloft.net, 
 krzk+dt@kernel.org, andrew@lunn.ch, ming.xu@motor-comm.com, 
 sijia.huang@gl-inet.com, wei.zhang@gl-inet.com, mmyangfl@gmail.com, 
 devicetree@vger.kernel.org, conor+dt@kernel.org, olteanv@gmail.com, 
 edumazet@google.com, david.laight.linux@gmail.com, willemb@google.com, 
 xiaolin.xu@motor-comm.com, linux-kernel@vger.kernel.org, 
 jianmin.wang@motor-comm.com, kuba@kernel.org
To: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <20261222071251.3430711-4-kyle.switch@motor-comm.com>
References: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
 <20261222071251.3430711-4-kyle.switch@motor-comm.com>
Message-Id: <179795139914.22312.10468827932307138781.robh@kernel.org>
Subject: Re: [PATCH v20 net-next 3/5] dt-bindings: net: dsa: motorcomm:
 merge yt9224 into yt921x schema


On Tue, 22 Dec 2026 15:12:49 +0800, Kyle Switch wrote:
> The Motorcomm YT9224 is a member of the YT922x Ethernet switch family,
> and its devicetree binding is structurally identical to the existing
> YT921x binding: both describe a DSA switch with internal PHYs on an
> internal MDIO bus, an optional external MDIO bus, and ethernet-ports
> with the same required properties.
> 
> Merge the YT9224 binding into motorcomm,yt921x.yaml to avoid duplicated
> schema boilerplate:
> 
> - Extend the compatible enum with "motorcomm,yt9224".
> - Update the title and description to cover both the YT921x and YT922x
>   families, including the YT9224 port layout (4 internal 2.5GbE PHYs on
>   Port 4-7 and 2 SerDes ports on Port 0 and 8).
> - Keep the YT9224 example as a second example in the merged schema.
> 
> Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
> ---
>  .../bindings/net/dsa/motorcomm,yt921x.yaml    | 116 ++++++++++++++++--
>  1 file changed, 107 insertions(+), 9 deletions(-)
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:
./Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml:288:7: [error] no new line character at the end of file (new-line-at-end-of-file)

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.example.dts:175.36-177.23: ERROR (duplicate_label): /example-1/mdio/switch@1d/mdio/phy@4: Duplicate label 'sw_phy4' on /example-1/mdio/switch@1d/mdio/phy@4 and /example-0/mdio/switch@1d/mdio/phy@4
ERROR: Input tree has errors, aborting (use -f to force output)
make[2]: *** [scripts/Makefile.dtbs:138: Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.example.dtb] Error 2
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/builds/robherring/linux-dt-review/Makefile:1711: dt_binding_check] Error 2
make: *** [Makefile:248: __sub-make] Error 2

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261222071251.3430711-4-kyle.switch@motor-comm.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

