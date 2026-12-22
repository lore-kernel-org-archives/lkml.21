Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967757;
	b=ZdBKknP7umiBZmHepmQunV4+u5smf07TxJa8ecf7HIXHMcO9Hm9qxEpCb75QDvIq6BEv
	 1Yjbjcluu8+2ug9JW3LWFTc9NEwidKiZhqNtOPXbamS14Z1/MgUQEUDav/+kvWe9QWqWB
	 iunPgKo98XJ3/Xl5VNt8t3LBfcc2oPFEdC4RLNS76WrKbi9l6QF0457fzozzLPaGt1c8y
	 XaJ7spdzL35kM9iji8tpMTQmYkR5zLE01Ab3k2tKf7qx1l5E5+uHMsd6ne8CBROjERU2o
	 7ZAJd3R0cddHuOu9++nxikWReupilIYfFgn6CSLlPA8BkIFUyoUqvQ/kkZRpk0ubsLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=wb7jDgSEo5HRDhL+T3Pqf/njjfWEKKyNW+3iDnj+PPc=;
	b=vkZ1qdmUH05odO7Y95C870TS5xC5n0P3Y+FrCUJDkMGuXxS6QSBbsXUDR7Tu7oVmzOow
	 /WfTlnSa5tYtWbbRInanK6K3GJ1L2wtmGznsDRkBNhhnSfBStyWK0NriykpynQBNNcFAc
	 JOEb+17j73LOumNfwU+UuEl1uJdQSZWNMwCdYQWWXOEPaLwRgyQoQIOh6no1nPOwdiNrl
	 jNoSEHl1GcLjG3HKAbnHSxaYcNBD6k/EaM0lG0u1lG/jssNAMC3GDWsCpWXECsLlX+4Qo
	 hQhEHq/d+Wx0Uejn3e5mqRoawwI29q1J6qKMm/ykwumFTq+LMXiK2FoP4uEMDwdihUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEcY7cxt;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C194B606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C194B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEcY7cxt
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94b098d8ce5so81029385a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967756; x=1798572556; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wb7jDgSEo5HRDhL+T3Pqf/njjfWEKKyNW+3iDnj+PPc=;
        b=pEcY7cxtie8rFd8vOuK6/mwgZqTLtAFFjRkmG3MK7d7Sn6ysInKoN5Wqi2j02vflvo
         ohQjyXmd+qxI59OtVK9jG9Er3MGSSFziJzNlmD0QhOIZ8e7lfx3ZQ6pof855qp3hZzXd
         yG+GXgiwoyC5omtgPqmIDjqL97oH6JQiL+u7uPZ2ZXQeOz1UEk5FqnyVYDFuts0i9SM5
         /Hgu7ZZC15eFh45xHHb8Oib4MxBbaL3Qyng8f4wKDaYn2HmCy5N0bd/92hd+Dos3Bh/c
         q2wZj03iEpVv/NOxtj69x10JtRy6d2HoXYyNizDWVIZr58SBzBskxl3p9m+y1ikOOTIA
         GYWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967756; x=1798572556;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wb7jDgSEo5HRDhL+T3Pqf/njjfWEKKyNW+3iDnj+PPc=;
        b=K4nfU2WXu0UKDi4EGl6jj568KEnpRhYMcb4w4stYaaxsoRDawpjM71wjkegjeSMlrF
         1obcNFXKeI7T/z3QrRrapeMbgHz5tW22xh47RlCSaBKDbHSRLogKt2gV6uxqQ+YHRrcj
         +QYeI4qud/0h57S5QjkIIgJjGVkHkYwIUPK3Pxrf3N0zaytN7FDvIxw2Gizb9D619YCM
         8p68dwGonpACU+JVqCF5cf5FLdKlMpy/ou3A8nrC6FWGCo/j7RbfW5CbCicEZWPsWoMb
         iMem5ym96qirxAumW1kkiUx1/uHSljFTXiRFdiXeEm4lhw7RyR2Bpd6WRt2KkpdChFiP
         VMzQ==
X-Forwarded-Encrypted: i=1; AL+hErEZrc5Zv+yaZe/EC0Q603qW7OMg6gNndVgOBviaMbd/RxEzNW13eQGQudKY903auJKEtdFKkCGITbS0fac=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHOmvpqn1Dv9aVa50aR/1MG1KiaXnOTNqC0qVGFCW3iLAuxCCS
	L8hZpGr2NnOjbZ1NWeBAyHCuzWSJNnkZ6mnoTrzapnbrJ/S+AsDq93ZH
X-Gm-Gg: AZFdTZcqIleSqdWr7UOpkbslfUmsrmmqirnp9qxamftRCgNxytYhYK/n4op0rRaQz6Q
	p6E4a6SEgoA0H4QUgu5o/A8AdiV7jij5EKaiEzhlOqF1GqQ/0K5mBJwn6IYcj+2Sb0oevV20oJ2
	x+e/frh1t/IF0kOdMq7hspgonrnfdMWNGOMN4BUphGdKtY70g7Kf0F456PMXr6mUKj80q6Dd2wk
	XmG2ddq1So79I6PoQmL2qAqpBaNunKASNBGAszboK1OCxPsGjm40taWj7pnMRuEIgk5mEePAVeW
	bcehlbN4qrlPO7taTxWTlJPD022G8JNc0/MQc4FbwJO3kDZk7Ub6YcVVogLR+woNWwBx3kVkWRh
	DcbKk4CwcdkUhpt/vkGiH2NeGWBYYuClP3mf7LPiuXGK/zZtCZWKYIUJxX8tpbaAi6p+3yTm9J3
	Y82vOlom9pt/TudzznOwR/BM5UjdgMg+ONeVB9a9fBvSS2zXw5GTnIKRqYfnmENFKrmfzBJJ2H0
	X2a4d8N5780z3a05ZKGmNfXSSAzfHAgkr0SDOE5z2dERv/Me0pWqfwi9cbS4wzFXsqYwsuGdKD1
	BEdigWVObeABRwbhumaTUBTZUg4uVz5p9UHj
X-Received: by 2002:a05:620a:280d:b0:953:72f6:2be1 with SMTP id af79cd13be357-9562d93af82mr600679985a.42.1797967755561;
        Tue, 22 Dec 2026 11:29:15 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95316516c2dsm698603385a.10.2026.12.22.11.29.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:29:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 14:29:14 -0500
Message-Id: <DNRIDJI4E1NJ.26D6SQ2JYT8F0@gmail.com>
Subject: Re: [PATCH iwl-next v2 06/14] idpf: psp: add support for psp
 capabilities
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-7-stani@google.com>
In-Reply-To: <20261216102331.1525250-7-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for negotiating the PSP capabilities:
> - Introduce VIRTCHNL2_OP_PSP_GET_CAPS (565), enum virtchnl2_psp_caps
>   and struct virtchnl2_psp_get_caps (64 bytes, sent from the stack).
> - Introduce the common PSP key definitions:
>   enum virtchnl2_psp_key_type, VIRTCHNL2_PSP_KEY_SIZE_V0/V1,
>   enum virtchnl2_psp_domain_type and struct virtchnl2_psp_key_domain.
> - Implement idpf_send_get_psp_caps(), which requests all PSP
>   capabilities, and call it from idpf_psp_negotiate_caps(). PSP stays
>   disabled unless PSP version 0 keys are granted. The granted
>   capabilities are stored in adapter->psp.psp_caps.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 15 ++++-
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  3 +
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 66 +++++++++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |  2 +
>  include/linux/net/intel/virtchnl2.h           | 62 +++++++++++++++++
>  5 files changed, 147 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/eth=
ernet/intel/idpf/idpf_psp.c
> index 8d371a3a446a..1164698a7060 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
> @@ -18,8 +18,9 @@
>  static int idpf_psp_negotiate_caps(struct idpf_adapter *adapter)
>  {
>  	struct virtchnl2_crypto_get_caps crypto_caps =3D { };
> +	struct virtchnl2_psp_get_caps psp_caps =3D { };
>  	struct device *dev =3D &adapter->pdev->dev;
> -	u32 sadb_entries;
> +	u32 caps, sadb_entries;
>  	int err;
> =20
>  	err =3D idpf_send_get_crypto_caps(adapter, &crypto_caps);
> @@ -51,6 +52,18 @@ static int idpf_psp_negotiate_caps(struct idpf_adapter=
 *adapter)
>  		return -EOPNOTSUPP;
>  	}
> =20
> +	err =3D idpf_send_get_psp_caps(adapter, &psp_caps);
> +	if (err)
> +		return err;
> +
> +	/* The driver only allocates and inserts PSP version 0 keys */
> +	caps =3D le32_to_cpu(psp_caps.psp_caps);
> +	if (!(caps & VIRTCHNL2_CAP_PSP_PROTO_V0)) {
> +		dev_notice(dev, "PSP version 0 keys not granted by CP\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	adapter->psp.psp_caps =3D caps;
>  	adapter->psp.sadb_entries =3D sadb_entries;
>  	adapter->psp.saidx_width =3D crypto_caps.saidx_width;
> =20
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net=
/ethernet/intel/idpf/idpf_psp_def.h
> index 3a9e40284106..0829d0bbd92b 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
> @@ -17,6 +17,8 @@
>   *	     idpf_is_psp_ena()
>   * @sadb_entries: SADB size granted by VIRTCHNL2_OP_CRYPTO_GET_CAPS
>   * @saidx_width: SA index width granted by VIRTCHNL2_OP_CRYPTO_GET_CAPS
> + * @psp_caps: PSP capabilities granted by VIRTCHNL2_OP_PSP_GET_CAPS, see
> + *	      enum virtchnl2_psp_caps
>   * @psp_dev: the PSP device, see idpf_psp_register()
>   * @caps: capabilities of @psp_dev
>   */
> @@ -24,6 +26,7 @@ struct idpf_adapter_psp {
>  	bool enabled;
>  	u32 sadb_entries;
>  	u8 saidx_width;
> +	u32 psp_caps;
>  	struct psp_dev *psp_dev;
>  	struct psp_dev_caps caps;
>  };
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/driver=
s/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> index 65f7a9f63f90..ba114324d818 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> @@ -69,3 +69,69 @@ int idpf_send_get_crypto_caps(struct idpf_adapter *ada=
pter,
>  	libie_ctlq_release_rx_buf(&xn_params.recv_mem);
>  	return err;
>  }
> +
> +/**
> + * idpf_print_psp_caps - Print values inside virtchnl2_psp_get_caps
> + * @adapter: Driver specific private structure
> + * @caps: Pointer to virtchnl2_psp_get_caps structure
> + */
> +static void idpf_print_psp_caps(struct idpf_adapter *adapter,
> +				const struct virtchnl2_psp_get_caps *caps)
> +{
> +	u32 psp_caps =3D le32_to_cpu(caps->psp_caps);
> +
> +	dev_dbg(&adapter->pdev->dev,
> +		"virtchnl2_psp_get_caps: psp_caps=3D0x%08x (PROTO_V0=3D%u, PROTO_V1=3D=
%u, REQUEST_ROTATION=3D%u, DOMAIN=3D%u)\n",
> +		psp_caps,
> +		!!(psp_caps & VIRTCHNL2_CAP_PSP_PROTO_V0),
> +		!!(psp_caps & VIRTCHNL2_CAP_PSP_PROTO_V1),
> +		!!(psp_caps & VIRTCHNL2_CAP_PSP_REQUEST_ROTATION),
> +		!!(psp_caps & VIRTCHNL2_CAP_PSP_DOMAIN));
> +}
> +
> +/**
> + * idpf_send_get_psp_caps - Send VIRTCHNL2_OP_PSP_GET_CAPS request to CP
> + * @adapter: Driver specific private structure
> + * @caps: Output buffer for virtchnl2_psp_get_caps
> + *
> + * Request all PSP capabilities, PSP capabilities that are not requested=
 are
> + * not available.
> + *
> + * Return: 0 on success, negative on failure.
> + */
> +int idpf_send_get_psp_caps(struct idpf_adapter *adapter,
> +			   struct virtchnl2_psp_get_caps *caps)
> +{
> +	struct libie_ctlq_xn_send_params xn_params =3D {
> +		.chnl_opcode	=3D VIRTCHNL2_OP_PSP_GET_CAPS,
> +		.timeout_ms	=3D IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC,
> +	};
> +	struct virtchnl2_psp_get_caps send_caps =3D {
> +		.psp_caps =3D cpu_to_le32(VIRTCHNL2_CAP_PSP_PROTO_V0 |
> +					VIRTCHNL2_CAP_PSP_PROTO_V1 |
> +					VIRTCHNL2_CAP_PSP_REQUEST_ROTATION |
> +					VIRTCHNL2_CAP_PSP_DOMAIN),
> +	};
> +	int err;
> +
> +	err =3D idpf_send_mb_msg_stack(adapter, &xn_params, &send_caps);
> +	if (err) {
> +		dev_err(&adapter->pdev->dev, "Failed to get PSP caps: %d\n",
> +			err);
> +		return err;
> +	}
> +
> +	if (xn_params.recv_mem.iov_len < sizeof(*caps)) {
> +		dev_err(&adapter->pdev->dev, "Invalid PSP caps reply size: %zu\n",
> +			xn_params.recv_mem.iov_len);
> +		err =3D -EIO;
> +		goto release_rx;
> +	}
> +
> +	memcpy(caps, xn_params.recv_mem.iov_base, sizeof(*caps));
> +	idpf_print_psp_caps(adapter, caps);
> +
> +release_rx:
> +	libie_ctlq_release_rx_buf(&xn_params.recv_mem);
> +	return err;
> +}
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h b/driver=
s/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
> index cf82ac9182ef..b1c64575b417 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
> @@ -9,5 +9,7 @@
> =20
>  int idpf_send_get_crypto_caps(struct idpf_adapter *adapter,
>  			      struct virtchnl2_crypto_get_caps *caps);
> +int idpf_send_get_psp_caps(struct idpf_adapter *adapter,
> +			   struct virtchnl2_psp_get_caps *caps);
> =20
>  #endif /* !_IDPF_PSP_VIRTCHNL_H_ */
> diff --git a/include/linux/net/intel/virtchnl2.h b/include/linux/net/inte=
l/virtchnl2.h
> index 9df7e417e2ce..98f6795ae534 100644
> --- a/include/linux/net/intel/virtchnl2.h
> +++ b/include/linux/net/intel/virtchnl2.h
> @@ -86,6 +86,7 @@ enum virtchnl2_op {
>  	VIRTCHNL2_OP_DEL_FLOW_RULE			=3D 553,
>  	/* Crypto/PSP opcodes */
>  	VIRTCHNL2_OP_CRYPTO_GET_CAPS			=3D 564,
> +	VIRTCHNL2_OP_PSP_GET_CAPS			=3D 565,
>  };
> =20
>  /**
> @@ -1845,4 +1846,65 @@ struct virtchnl2_crypto_get_caps {
>  };
>  VIRTCHNL2_CHECK_STRUCT_LEN(256, virtchnl2_crypto_get_caps);
> =20
> +/* PSP capability flags */
> +enum virtchnl2_psp_caps {
> +	/* PSP capability 0 is reserved */
> +	VIRTCHNL2_CAP_PSP_PROTO_V0			=3D BIT(1),
> +	VIRTCHNL2_CAP_PSP_PROTO_V1			=3D BIT(2),
> +	VIRTCHNL2_CAP_PSP_REQUEST_ROTATION		=3D BIT(3),
> +	/* If not granted, the domain field of PSP requests is ignored */
> +	VIRTCHNL2_CAP_PSP_DOMAIN			=3D BIT(4),
> +};
> +
> +/**
> + * struct virtchnl2_psp_get_caps - PSP global capabilities
> + * @psp_caps: See enum virtchnl2_psp_caps
> + * @padding: Padding to 64 bytes
> + *
> + * Request and response of VIRTCHNL2_OP_PSP_GET_CAPS. PSP capabilities a=
re set
> + * per function: a capability that is not requested is not available.
> + */
> +struct virtchnl2_psp_get_caps {
> +	__le32 psp_caps;
> +	u8 padding[60];
> +};
> +VIRTCHNL2_CHECK_STRUCT_LEN(64, virtchnl2_psp_get_caps);
> +
> +enum virtchnl2_psp_key_type {
> +	VIRTCHNL2_PSP_KEY_TYPE_V0			=3D 1,
> +	VIRTCHNL2_PSP_KEY_TYPE_V1			=3D 2,
> +};
> +
> +#define VIRTCHNL2_PSP_KEY_SIZE_V0			16
> +#define VIRTCHNL2_PSP_KEY_SIZE_V1			32
> +
> +/* PSP key domain types. Types VIRTCHNL2_PSP_DOMAIN_RESERVED_START to
> + * VIRTCHNL2_PSP_DOMAIN_RESERVED_END are reserved for future versions of=
 the
> + * API.
> + */
> +enum virtchnl2_psp_domain_type {
> +	VIRTCHNL2_PSP_DOMAIN_NONE			=3D 0,
> +	VIRTCHNL2_PSP_DOMAIN_RESERVED_START		=3D 1,
> +	VIRTCHNL2_PSP_DOMAIN_RESERVED_END		=3D 0x7fff,
> +	/* 0x8000 to 0xFFFF are reserved */
> +};
> +
> +/**
> + * struct virtchnl2_psp_key_domain - PSP key domain
> + * @type: See enum virtchnl2_psp_domain_type
> + * @pad: Reserved/padding
> + * @value: Security context used as part of the PSP SPI binding, must be=
 0
> + *	   if @type is VIRTCHNL2_PSP_DOMAIN_NONE
> + *
> + * Key domains prevent steering attacks: PSP does not authenticate the I=
P
> + * header, so a compromised VM changing the destination IP address must =
not
> + * be able to decrypt the packets of another VM on the same host.
> + */
> +struct virtchnl2_psp_key_domain {
> +	__le16 type;
> +	u8 pad[6];
> +	__le64 value;
> +};
> +VIRTCHNL2_CHECK_STRUCT_LEN(16, virtchnl2_psp_key_domain);
> +
>  #endif /* _VIRTCHNL_2_H_ */

