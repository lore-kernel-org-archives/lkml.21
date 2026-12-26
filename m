Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271805;
	b=Y7Ie5l0nTuRR0NX7tgDA8Ld5wXMtWzGc2Q5Lf7bPiz46YYaYvt0k4ez4BfYV2/5/ncHa
	 ThgW0oUTJ7RUy7ZCOnPH8A/2orCruQ2HUTpaP5HjD/XRMWfRJ6sk0hJrl+hU8QdAhLEje
	 w/knfrH8uMvgHJtOck8kjZ8Prc/kPjW8ZV6FghZjnM4GIrPEj4kFijRsHY4Ncqjdr7cJj
	 375VZQ6jGcdZesfc97zfxoxmWQHicCCU0t7xe1UjskFGg4WiJ9SuzZF5rYB6LYvXuUSxR
	 k6NTxqiZshS5eBcSHViQ7KtiPvBL6vIWZa834UG4+tSMRCv5+ev2AX5DBFqd026DFvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271805;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lTWcwfiYVTVEgaGTo/LBSj+SgfbaTZjb7knRv6tqKQ4=;
	b=rxOg45PiLANDQBOCYQ+li30286BjiIoIfr9FwZKr1tKYNd8thNZgMKiJO6MEJFsMug6d
	 YwZN1QMH6J2hbMi1aWDkTlnz5zyDD2N2ctkXHzx2OeW8x3V2WqtGR5JO2/pPNF6sWTmyJ
	 ZuuPtQx6+XQxoE9KBs2ECMV4lwL2AVqubbiWdppcdnZfjxTMk6TRl5EO0Y3FGVsnePJSb
	 tzOt7DdJi581IZd7LGJrxpDtfwp/8VEfIyffGTnMWbeYVkp5kTerjfC6Gw3AeBzgfh8co
	 CWuzuNA0EULJvrOuGZF42CydhZbgyZxdBGYNKrbY6mgH/vrgpiwsuFaAwDb/BIFpMCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H5N/P9QB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B10D606A321;
	Sat, 26 Dec 2026 07:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5N/P9QB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C22981F000DA;
	Sat, 26 Dec 2026 07:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798271805;
	bh=lTWcwfiYVTVEgaGTo/LBSj+SgfbaTZjb7knRv6tqKQ4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=H5N/P9QBaEOLKXdtMS+HGozEhUtHg0ViZAsW8tZe3En9CKBY1HKuReBAbbxRoCHu/
	 yKeonM+CFJVI//KWej4Pe3rYLyKYDP8HiypVk6IZHfhUW5aiM/VlzolbafD4S1cFmU
	 l7dIzsH1ssr+eR+WHohH7WTpnmPh1bii0LpQRCYmwZcW3PZTjR/vAra1TQECbJX8OT
	 OTobdJlYAP9ac5fToYhT5Hvso9muFcISKnROYi4az8IvZzYD3FtnXKagJxd56nJPMX
	 jtyZ3slyoD2l3hGANzoB5NakM3jFIdwTfBvaenptk2GW7aU4DeZAxXWKjI3B9GPTmH
	 lVHvyVnRu8Ocg==
Subject: Re: [PATCH v20 net-next 3/5] dt-bindings: net: dsa: motorcomm: merge
 yt9224 into yt921x schema
From: netdev-bot+sashiko@kernel.org
To: kyle.switch@motor-comm.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, mmyangfl@gmail.com,
 horms@kernel.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, david.laight.linux@gmail.com, ming.xu@motor-comm.com,
 xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com,
 sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Date: Sat, 26 Dec 2026 07:56:43 +0000
Message-ID: <179827180337.179043.7841726247113353925@kernel.org>
In-Reply-To: <20261222071251.3430711-4-kyle.switch@motor-comm.com>
References: <20261222071251.3430711-4-kyle.switch@motor-comm.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] dt-bindings: duplicate sw_phy4 label in motorcomm,yt921x.yaml
  examples
- [Low] The commit message calls this patch a merge of an existing YT9224
  binding into motorcomm,yt921x.yaml, done to "avoid duplicated schema…
- [Low] The patch leaves
  Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml…
- [Low] The patch gives YT9224 its own compatible and describes a
  port/PHY layout that differs from the YT921x parts.

--

dt-bindings: net: dsa: motorcomm: merge yt9224 into yt921x schema

This patch adds a "motorcomm,yt9224" compatible to the existing
motorcomm,yt921x.yaml DSA switch binding. It also updates the title and
descriptions to cover the YT922x family, adds a second binding maintainer,
and adds a YT9224 example.

> Merge the YT9224 binding into motorcomm,yt921x.yaml to avoid duplicated
> schema boilerplate:

[Severity: Low]
Is "merge" the right word here? I can't find an existing YT9224 binding
in the tree to merge from. Searching for yt9224 at the parent commit finds
nothing, and this patch doesn't delete a motorcomm,yt9224.yaml.

The same applies to:

> - Keep the YT9224 example as a second example in the merged schema.

As far as I can tell, the patch adds a new DT ABI compatible,
"motorcomm,yt9224", and a new example.

Could the subject and body describe this as adding YT9224 support, so DT
reviewers treat it as a new ABI?

The commit message also doesn't mention the new maintainers entry:

  - Kyle Switch <kyle.switch@motor-comm.com>

> diff --git a/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml
> index 93ba5b181205b..cb34983c514e5 100644
> --- a/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml
> +++ b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml

[ ... ]

> @@ -26,7 +30,9 @@ description: |
>  
>  properties:
>    compatible:
> -    const: motorcomm,yt9215
> +    enum:
> +      - motorcomm,yt9215
> +      - motorcomm,yt9224
>  
>    reg:
>      enum: [0x0, 0x1d]
> @@ -38,17 +44,18 @@ properties:
>      $ref: /schemas/net/mdio.yaml#
>      unevaluatedProperties: false
>      description:
> -      Internal MDIO bus for the internal GbE PHYs. PHY 0-7 are used for Port
> -      0-7 respectively.
> +      Internal MDIO bus for the internal PHYs. For YT921x, PHY 0-7 are used for
> +      Port 0-7 respectively. For YT9224, PHY 4-7 are used for Port 4-7
> +      respectively.

[Severity: Low]
Should the schema enforce the YT9224 layout, rather than only describing
it in the text?

According to the new description, YT9224 has internal PHYs only at
addresses 4-7 and SerDes on ports 0 and 8. On YT921x, port 0 is a GbE PHY
port.

Even so, the only constraint on ports is still:

allOf:
  - $ref: dsa.yaml#/$defs/ethernet-ports

The mdio node is also just a $ref to /schemas/net/mdio.yaml#, and no
if/then block is keyed on motorcomm,yt9224.

So a YT9224 node would still pass dt_binding_check if it had any of these:

  - phy@0..phy@3 under mdio
  - ethernet-port@1..@3 or ethernet-port@9
  - phy-mode = "internal" on ports 0 or 8

This also doesn't fit the commit message calling the two bindings
"structurally identical", since the description added here documents a
different topology.

For what it's worth, the YT921x SKUs under the yt9215 compatible are
already unconstrained in the same way.

[ ... ]

> @@ -188,3 +195,94 @@ examples:

[ ... ]

> +                /* SerDes port 8, CPU port */
> +                ethernet-port@8 {
> +                    reg = <8>;
> +                    phy-mode = "usxgmii";
> +                    ethernet = <&eth0>;
> +
> +                    fixed-link {
> +                        speed = <5000>;
> +                        full-duplex;
> +                    };
> +                };
> +            };
> +        };
> +    };
> \ No newline at end of file

[Severity: Low]
After this patch the file ends without a trailing newline.

Documentation/devicetree/bindings/.yamllint extends yamllint's relaxed
preset, which leaves the new-line-at-end-of-file rule at error level.
Won't the yamllint step of dt_binding_check report this? checkpatch warns
about it too.

Later patches in the series don't touch this file, so the missing newline
is still there at the end of the series.

[ ... ]

> @@ -188,3 +195,94 @@ examples:
>              };
>          };
>      };
> +
> +  - |
> +    mdio {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        switch@1d {
> +            compatible = "motorcomm,yt9224";
> +            /* default 0x1d, alternate 0x0 */
> +            reg = <0x1d>;
> +
> +            mdio {
> +                #address-cells = <1>;
> +                #size-cells = <0>;
> +
> +                sw_phy4: phy@4 {
> +                    reg = <0x4>;
> +                };
> +
> +                sw_phy5: phy@5 {
> +                    reg = <0x5>;
> +                };
> +
> +                sw_phy6: phy@6 {
> +                    reg = <0x6>;
> +                };
> +
> +                sw_phy7: phy@7 {
> +                    reg = <0x7>;
> +                };
> +            };
> +
> +            ethernet-ports {
> +                #address-cells = <1>;
> +                #size-cells = <0>;
> +
> +                /* SerDes port 0 */
> +                ethernet-port@0 {
> +                    reg = <0>;
> +                    label = "wan";
> +                    phy-mode = "2500base-x";
> +
> +                    fixed-link {
> +                        speed = <2500>;
> +                        full-duplex;
> +                    };
> +                };
> +
> +                /* Internal PHY ports 4-7 */
> +                ethernet-port@4 {
> +                    reg = <4>;
> +                    label = "lan1";
> +                    phy-mode = "internal";
> +                    phy-handle = <&sw_phy4>;
> +                };
> +
> +                ethernet-port@5 {
> +                    reg = <5>;
> +                    label = "lan2";
> +                    phy-mode = "internal";
> +                    phy-handle = <&sw_phy5>;
> +                };
> +
> +                ethernet-port@6 {
> +                    reg = <6>;
> +                    label = "lan3";
> +                    phy-mode = "internal";
> +                    phy-handle = <&sw_phy6>;
> +                };
> +
> +                ethernet-port@7 {
> +                    reg = <7>;
> +                    label = "lan4";
> +                    phy-mode = "internal";
> +                    phy-handle = <&sw_phy7>;
> +                };
> +
> +                /* SerDes port 8, CPU port */
> +                ethernet-port@8 {
> +                    reg = <8>;
> +                    phy-mode = "usxgmii";
> +                    ethernet = <&eth0>;
> +
> +                    fixed-link {
> +                        speed = <5000>;
> +                        full-duplex;
> +                    };
> +                };
> +            };
> +        };
> +    };
> \ No newline at end of file

[Severity: Medium]
Does this example build with make dt_binding_check? The existing
motorcomm,yt9215 example in this file already defines the label sw_phy4
on its own phy@4 node, and this new example defines it again.

dt-extract-example combines all entries under examples: into a single
motorcomm,yt921x.example.dts, with each example as a sibling subtree.
Labels therefore have to be unique across the whole file, not just
within one example.

In scripts/dtc/checks.c the check is registered as an error rather than
a warning:

ERROR(duplicate_label, check_duplicate_label_node, NULL);

So dtc should reject the combined file with a duplicate_label error on
sw_phy4, and motorcomm,yt921x.example.dtb won't be built. That also
means neither example gets validated against the schema, including the
yt9215 one that worked before this patch.

There is no runtime impact, but the failure is deterministic, and later
patches in the series don't fix it.

Could the labels in the second example be renamed so they are unique in
the file, for example yt9224_phy4 through yt9224_phy7, with the
phy-handle references in ethernet-port@4 through ethernet-port@7 updated
to match? Only sw_phy4 collides today, but renaming all four would keep
the example consistent.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222071251.3430711-1-kyle.switch%40motor-comm.com
