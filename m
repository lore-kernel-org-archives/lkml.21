Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798320822;
	b=LxAQvCJo0nMhq43K5Wyf/kVF3jGIYit2aznQ0+h67e3d2aNouE6bLzsjw3qQkkMwMsMK
	 36Ticxi7s6pePSsybpU/+HZHXQiS5BJQj3zQHSSFZHWfEQ2pTYUvSZ3UlPfmqdzcG5U3S
	 Qbco7YNGu/ByjPei/5T85drBSP9zJDym5NclOYB8WmNch0100lpzPvgFTTJQ5c0VKB8P1
	 Nu6j+nlztdfWa3r02EDmWh33lOXyAkas62jgNAexsZDxZxKTqNwUdkeSt1BX5nbiKAlgb
	 pddH0tYSZIOA03kOWeRIUfPagvF39MwbYXLxwQmxCD1jrpNC1zUiTiMPX83BJWjuDGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798320822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
	b=oCEA1F1lkgL71hM3gQNvGVqIRxriu7Z1SzLMngqUodWL6rUCcnaQfG4FQ7MhRcp6HhUt
	 PkcttxS9VkCX7+PMzwU4bD0AYqLfnpmvcCzEqMP6AVIiyLQzfhI5YZkVZD3+8AN3eVGdQ
	 oEb/Me96/G/HGuKlK1r2ZmYvSV0dlmrEG2WVjbFMbf46RVloXGMLWJnToU+fxa3DarV0x
	 plAKv0AlPpZFSL/wtkVm/PWC5BrAXN/0dXf5nv8876KLd4ez2naaok2WkdB80wXhtplIA
	 O/OoHTiql5Wtag8/yMNeDQ/BXL4hYP5Do80bocmvt3de9EEmrqGNHGyrNjDIwvjFfZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scJYZWXS;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7097606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7097606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scJYZWXS
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1d6231bbce7so1383550c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798320821; x=1798925621; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
        b=scJYZWXSBOlqpVzs4EAjbXkGpasownwZFzLsvBD/NkgKsrxXVxUgQ/vO1eIwsURXJi
         KStGZyxBxP+ooxx+2VzZhmE0K5MeLOQOLEpCntAXErGD0nGWNYclvVAWV1SBx/493ULt
         +e1XbAuX5NBpsJlRzIM4CDWWzNQEoCi6CY2ckea46tzUoE05cSE4dteLKRDGXB0V5ILF
         +JJZ36DnCpBlc5iTX0yOr+RkmbOmAuYJhdj7LzPmDheREzKpjRjNT4vY/k0eHJDQ8ioU
         +0GpwZEGa/V7uotG4lRExdproFTK9iAhFo95f+2LaPVhPdQH+PaQwCJn3upu2thNtU4+
         CU0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798320821; x=1798925621;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
        b=Vpf+MdwZ2m4/RX+xDib6GmMWtcCf0x/UhVI6w6oAPoBHZdyxtnk4E2LpC6kFSxuDVO
         XjgRUjWlPBDBkVh+v/bzGaMNOIqUV5fhZ3At7r1GR3J4Te2YISBb6JhnI7zXW9yNGuxE
         I/9flIBRraZaPw0C4/23RBrDj+vSab4a5nZg6uk+YJne+J/+HiWrq6D7tfTBkx4n4zOd
         pBtblQUV1GHGey+n0Wc5W5axJirQK8rUsTVeZznhqzgHkbz7Da73d8dPBIJEiKjsadFl
         WrQj4JWUJppy5r7dtyygRCjxlAtQ+wJsKgwSQm+8MNL9kHsZayddOGJOJQx3uoqICtdE
         d13A==
X-Forwarded-Encrypted: i=1; AL+hErHUeOgW3knVPGvG3bvIeA/X3LzqKd4evTwFAre5NN6mHNzcB0HmWoxzMEB5vjidElEob0YGIB1Wgso8M+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd3EFFz9B/r6HYy92ITn7djj9R9JjTZUHLSnBRtuF9J+hV0H2a
	WVAwD8XRghnjRfrcBAOH4Lzi/uQL4em3pfuffmtymWMIQgLwhObMikII
X-Gm-Gg: AZFdTZdNhsFZIz7ZH/d6+hizOfisXuEzPmt3s0Phbp7RwhJbkfhuHynO7YtAwfBq5oN
	u1WmndDD9RrxChXjHCEp+2txsRf3eUhxdutgQm6k8y0zUs7FOiDhywwf2pgIpGOnBw+ak8hGeUE
	vcgCn1kUTi35pq7Wdc8dny1nH+KPE4fUjokQPsaUxVASxOags4EKj+OAcxvwEVUonBjgn2oj+/Q
	3fw/k/xOOofT3nThla6yFGwQz2+8Uc/3abQbyQRmpTSFg5ACP1suYfh+0CBnaz6xE9fq2cxhI0e
	uFXAb2SlMazMdsWF4xxHbyY6rdYfBpsAO33RKRQyp2RQdeazoDh4ApL19EhGOo6/Sacawt5/LQq
	tOg3truyI0H0XEgjkLIWh4do9oXLGwYanetcF52Rr8km4KLVvWzU8HHgoS99p0doJiDf7/iFe0r
	dRQGTtKJbYLUY2kQ7L5xbSZ3JDtAI1AZ348RvLXCk7XLhFi/xa9d/2byIQ8rvdwKbtXa7N9Kd4P
	FaGyCh6CKWrov+YIX/Ob/kw95AXn3apJiEIbdkmyhFPl+uQT4vn/mNoXhDY4x6oFWBt/0rSYyoV
	/Cnu4mJR76Bbk0uKEz589/hOaltX2dZnHM8k9hIivvgyKdZH9Jy8ycMs8tM9gvIK7qpfoi2x+1k
	2Gbv8AIY57ZMb2+w=
X-Received: by 2002:a05:7023:c9c6:10b0:1c3:bf29:9e2f with SMTP id a92af1059eb24-1c9b373834dmr16269546c88.3.1798320820868;
        Sat, 26 Dec 2026 13:33:40 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm59249201c88.2.2026.12.26.13.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:33:40 -0800 (PST)
Date: Sat, 26 Dec 2026 13:33:39 -0800
Message-ID: <6fcdd8397a4c5eec22b7ff32a02c39c8@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chen Zhong <chen.zhong@mediatek.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: input: mediatek,pmic-keys: Add MT6363
In-Reply-To: <20261213-aries-keys-v1-1-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com> <20261213-aries-keys-v1-1-1ba26a95e838@yahoo.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Venkat,

On Sun, Dec 13, 2026 at 02:04:19PM +0530, Venkat Yadlapati wrote:
> Add the keys of the MT6363 SPMI PMIC. Their press and release interrupts
> come from the interrupt controller of the PMIC and, unlike on the MT6397
> family, are described in the keys node.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> diff --git a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> index 140a862ecfbe..920f6510fb2a 100644
> --- a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> +++ b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> @@ -11,6 +11,21 @@ maintainers:
>  
>  allOf:
>    - $ref: input.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt6363-keys
> +    then:
> +      description:
> +        The interrupts of the MT6363 keys come from the interrupt controller
> +        of the SPMI PMIC, and are given in the keys node.
> +      required:
> +        - interrupts
> +        - interrupt-names
> +    else:
> +      properties:
> +        interrupts: false
> +        interrupt-names: false

Why put interrupts on the parent keys node instead of reusing
"interrupts" and "interrupt-names" that patternProperties already
defines on each child key node? Right now MT6363 allows interrupts in
both places even though the driver only checks the parent. Looking them
up on the child node first with of_irq_get_byname() and falling back to
platform_get_irq_byname() would match the existing schema and avoid the
unpaired 3-interrupt gap below.

> @@ -31,12 +46,25 @@ properties:
>            - mediatek,mt6357-keys
>            - mediatek,mt6358-keys
>            - mediatek,mt6359-keys
> +          - mediatek,mt6363-keys
>            - mediatek,mt6397-keys
>        - items:
>            - enum:
>                - mediatek,mt6365-keys
>            - const: mediatek,mt6359-keys
>  
> +  interrupts:
> +    minItems: 2
> +    maxItems: 4
> +
> +  interrupt-names:
> +    minItems: 2
> +    items:
> +      - const: powerkey
> +      - const: powerkey_r
> +      - const: homekey
> +      - const: homekey_r

If DT maintainers prefer keeping these on the parent node for MT6363,
then child-node interrupts should be forbidden for MT6363 and this needs
to reject a 3-interrupt configuration.

We will also need to coordinate with Angelo's SPMI MFD series once v13
is posted so the keys child node is described in mediatek,mt6363.yaml.

Thanks.

-- 
Dmitry
