Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953464;
	b=UkrxAtTUeYcIf4PdyZgBg7VhFUPITDskZcKHgOcJMt/ug5ebCs5JDYzbriDc/EQzy6l3
	 1rrN5yxfIGKfXqdYPkoLqupfhcBEsG5/L5wJZgGMvX+uqEY3Fsb/bgSkxRNtl0w4IOz9z
	 m+TUIvsjKC8nWAMSthw/H+ASIysaN1YRlCC1EOQC+5dMKF/UZY9kw4RPuFN2tindUmtnr
	 juNQUlt0h9MHHsH22Hjgc1xlS/t3f9J1MibxyAIyJur911YHjhM7un0xvBqaC8df/DYC5
	 J6IhwDIBr3+60Meqd4IpxZ2bladwngUlLJVCOsJbE3Ygn7WkUv8Kvw7hj1Rw0l16BSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=9Fa95siPp/FDfgxpR/PfEri95nJrarw5Aurz7T2DSuo=;
	b=ryN0A+is1ywrxbAvQIw6UKdNiWY4ZzKn7/YmnjP5sgwwkI0ZN7PKX4j399CPwE23RJVK
	 USBgcBN/mDjyN6PjPj6DR3u6rFlI/36oLY05FJ6dMRRFOtjHshCwJyN/h6jW/dqCg9OG/
	 LnT5S3TUhlgXP+n+JysVSMefpOxM1vycl17rBE4xH6CAioCoFIZyLk2pLxhwkqOJIp2/y
	 mULesraCWX01wzbdq2Fa15M4wp7ei+q6AXc4vaqrdPHet4/xTTtpV10Og0Ji6RofVwSde
	 SUiEn1aHAcpuTh2AwqZqrApJ8p9dt6yQ+XamKx6ZWTpZV5HNqJ8YJbaggmJ8JqtP0hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTFSd6GB;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C972606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C972606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTFSd6GB
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5607935b21cso14207421cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953462; x=1798558262; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Fa95siPp/FDfgxpR/PfEri95nJrarw5Aurz7T2DSuo=;
        b=WTFSd6GBh3aUGBtWfsxl+0NE0jgu1VqJ+5NhctQrf/MAlFJYXvbxxYgPuDw7ZawoFE
         z44oCGydDqOdxjSbzQSgHivypG/dykQpZ85VAqyUFJwBJGJwaUOobAuGs2l6pagprQtQ
         ujVxB9Z2jDjeIjblAdua11WpDtb0dOHH43JikIxzF6EMVkFKNjhFAdd79cwq2M1YqhUy
         MWu6u8pRRApBu790vH6XPYmIHrFhG58DUnlF6YaWOQ6JPP06dCbI/4vetojV1sKdckAb
         KFgVwYlwUaSxaEQHbkYzov5/VJDOwoyiby+NPzzKSY7w1jHMrbzWbLZhpy2dD/IadArG
         fFYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953462; x=1798558262;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Fa95siPp/FDfgxpR/PfEri95nJrarw5Aurz7T2DSuo=;
        b=ujCvCQI0ekG1mSaE6I//MJe3dFIwOmwBGNgFL8UTCVHJreV6Pw62qJHrAubEAea4ny
         l7IhtJnSiOwKV/B0+ENeW1iOzGThrCZZNUDK/wfPz8KVhFzGDrZsN54BDl4s0sgK9IkY
         AMvhlPiPz5BOerxyQK21hVYV0ecsneG3Yhb25ti+mqB/g9i3gGUAwthKfWaYaMHpjR71
         JNSBoHGKN0Ugisc6t3CEWJXxBCB4z/TubcTqN7CJIjjNxLnR1QWVASOVIlr9HZoIxgkO
         w0R+/8ajK8v2EHL95fWpZj751GK/eALvLcTdD0H4JY5EvLtQOk+fXcKkTnnxx3BaT+HF
         OYTA==
X-Forwarded-Encrypted: i=1; AL+hErHtsDI2WNA+77RfvsHYb/th1x+ey55oECQE0IDLnl2YiDKhJ+Na9TaqkXEjGYsUDlUPsh20g61th8Y/eJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUUsMlW+u07ZDbezjOG+D0Sg59Be2Fp3B885mxuQ6CcDglxmfu
	SuqAnTmWWlFQ2vgSGZ3JKsdnIZxoLmGF6ZGTKih6Wy5fmfK+91r788b/
X-Gm-Gg: AZFdTZezRMI2KGALIAourlKnblYna/5Q81mHVkBUvHWB0EMib/PCXO3lg3hjnZKj/I6
	ZCRFH/kDwOAnqzQvE3vp5IBpwnLYafS8ppFcnvu2Ihj1pnKcGj/qEw7UDd+9L6y5fN/V51sCvoO
	DQfktm4uHYNxyYuTkyahgmHRn38lmDbCNfyo8ttuKDDbeQ3fT+He8Cd+NMT0N3pBsfs27jd7DhR
	LhvtdkxvWioEJZRLBVDNpMXbbfKyq5loSFET8BIfoQ3Gir00OkAFF471uoJfaPY0yzHEtRVhyKe
	FfrgqAL+ejOMApU+lWxhdUUwm7AhEWTgNO8B6QolAAWmpoJIEnEjFFp2agUMfSrOZbsH872sr4H
	09w3Y9+iV8OnftMkCZBuuReeyjD1FGRP1FIlpRi/4b7XQ9qTNG6jxk3x4t89U0Xa2iBZUY3/gBJ
	Dxoh2w9Rs/i/5UNRzWYre344dAEZGdJFAavdCD1I8WNE8O3E9PK0BTG/jGqoweZ33sJMvVvQrcs
	6VwrMOO4sTjIk7822fN8vnWSLZUpIHDH6gHIRMrXYUpAq0UKZy/OS9EgEh5xUS1WWssDq3a0/qN
	WHSPhAP/vavrgpTOeuW8/hfTIgK83QKzSabgwQ==
X-Received: by 2002:a05:622a:9010:b0:560:8730:d175 with SMTP id d75a77b69052e-5608f479182mr33215271cf.39.1797953462005;
        Tue, 22 Dec 2026 07:31:02 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::7:9241])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm8148491cf.16.2026.12.22.07.31.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 07:31:01 -0800 (PST)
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
Date: Tue, 22 Dec 2026 10:31:00 -0500
Message-Id: <DNRDB4ZDBND9.1PCQQYUW4MIOF@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?=
 <bjorn@kernel.org>, "Boris Pismenny" <borisp@nvidia.com>, "Cosmin Ratiu"
 <cratiu@nvidia.com>, "Daniel Zahka" <daniel.zahka@gmail.com>, "Donald
 Hunter" <donald.hunter@gmail.com>, "Dragos Tatulea" <dtatulea@nvidia.com>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Jamal Hadi Salim" <jhs@mojatatu.com>, "Jiri Pirko" <jiri@resnulli.us>,
 "Leon Romanovsky" <leon@kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-rdma@vger.kernel.org>, "Mark Bloch" <mbloch@nvidia.com>, "Paolo
 Abeni" <pabeni@redhat.com>, "Pedro Tammela" <pctammela@mojatatu.com>,
 "Saeed Mahameed" <saeedm@nvidia.com>, "Simon Horman" <horms@kernel.org>,
 "Tariq Toukan" <tariqt@nvidia.com>, "Wei Wang" <weiwan@google.com>, "Willem
 de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kuniyuki Iwashima"
 <kuniyu@google.com>, =?utf-8?q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?=
 <ast@fiberby.net>, "Qingfang Deng" <qingfang.deng@linux.dev>,
 =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>, "Shuah
 Khan" <shuah@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Matthieu Baerts" <matttbe@kernel.org>, "David Ahern" <dsahern@kernel.org>,
 =?utf-8?q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>, "Hangbin Liu"
 <hangbin.liu@linux.dev>, "Alexandre Cassen" <acassen@corp.free.fr>
Subject: Re: [PATCH net-next v5 02/12] psp: add support for socket-less psp
 associations
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Todd Freed" <toddfreed@meta.com>, <netdev@vger.kernel.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
 <20261217234735.3362754-2-toddfreed@meta.com>
In-Reply-To: <20261217234735.3362754-2-toddfreed@meta.com>

On Thu Dec 17, 2026 at 6:47 PM EST, Todd Freed wrote:
[...]
> diff --git a/Documentation/netlink/specs/psp.yaml b/Documentation/netlink=
/specs/psp.yaml
> index f6af1a510d17..95af0ada4046 100644
> --- a/Documentation/netlink/specs/psp.yaml
> +++ b/Documentation/netlink/specs/psp.yaml
> @@ -103,6 +103,21 @@ attribute-sets:
>          name: sock-fd
>          doc: Sockets which should be bound to the association immediatel=
y.
>          type: u32
> +      -
> +        name: id
> +        doc: |
> +          ID of a Tx association which is not bound to a socket.
> +          Such associations can be attached to packets with the tc psp a=
ction.
> +        type: u32
> +        checks:
> +          min: 1
> +      -
> +        name: key-rotations
> +        doc: |
> +          Number of key rotations of the device (key-rotations in get-st=
ats)
> +          when an Rx SPI was allocated. The device decrypts the SPI unti=
l its
> +          key has been rotated twice more.

The device does not decrypt SPIs.

> +        type: uint
>    -
>      name: keys
>      attributes:
> @@ -354,6 +369,82 @@ operations:
>            attributes: []
>          pre: psp-device-get-locked
>          post: psp-device-unlock
> +    -
> +      name: rx-spi-alloc
> +      doc: |
> +        Allocate a new Rx key + SPI pair without binding it to a socket.
> +        The key is derived by the device and must be passed to the peer
> +        out of band, to be installed there with assoc-add. The kernel
> +        keeps no state for it: a tc rule takes the packets the device
> +        decrypted with the SPI with the flower psp_spi, psp_ver and
> +        psp_dev keys. The SPI is decrypted until the device key has been

Same comment as above.

> +        rotated twice more, after which the device can allocate it again=
:
> +        user space must remove rules matching it by then.
> +
[...]
> +
> +/**
> + * psp_assoc_unpublish() - remove an association from the ID registry
> + * @pas: association
> + *
> + * Drops the registry's reference, unless a concurrent caller already di=
d.
> + */
> +void psp_assoc_unpublish(struct psp_assoc *pas)
> +{
> +	if (xa_cmpxchg(&psp_assocs, pas->id, pas, NULL, 0) =3D=3D pas)
> +		psp_assoc_put(pas);
> +}
> +
> +static int psp_assoc_check_access(struct psp_assoc *pas, struct net *net=
)
> +{
> +	struct psp_dev *psd =3D pas->psd;

A bit strange to take pas as an argument just to lookup the psd on the
first line and then not use it for anything else.

> +	int err;
> +
> +	mutex_lock(&psd->lock);
> +	if (psp_dev_is_registered(psd))
> +		err =3D psp_dev_check_access(psd, net, true);
> +	else
> +		err =3D -ENODEV;
> +	mutex_unlock(&psd->lock);
> +
> +	return err;
> +}
> +
> +/**
> + * psp_assoc_get_by_id() - look up a published association
> + * @net: netns of the caller, must be the netns of the PSP device
> + * @id:  association ID
> + *
> + * Context: process context, may sleep: takes the PSP device's lock.
> + * Return: association with a reference taken, to release with
> + * psp_assoc_put(), or NULL.
> + */
> +struct psp_assoc *psp_assoc_get_by_id(struct net *net, u32 id)
> +{
> +	struct psp_assoc *pas;
> +
> +	rcu_read_lock();
> +	pas =3D xa_load(&psp_assocs, id);
> +	if (pas && !refcount_inc_not_zero(&pas->refcnt))
> +		pas =3D NULL;
> +	rcu_read_unlock();
> +
> +	if (pas && psp_assoc_check_access(pas, net)) {
> +		psp_assoc_put(pas);
> +		pas =3D NULL;
> +	}
> +

I think you could reduce a lot of this locking complexity if you make
the assoc xarray a per psp_dev field, and then just work under the
psp_dev lock.

> +	return pas;
> +}
> +EXPORT_SYMBOL_GPL(psp_assoc_get_by_id);
> =20
[...]
> +int psp_assoc_device_get_locked_admin(const struct genl_split_ops *ops,
> +				      struct sk_buff *skb,
> +				      struct genl_info *info)
> +{

I find it very confusing that this has the same naming prefix as
psp_assoc_device_get_locked(), but the logic is completely different.

> +	struct nlattr *dev_id =3D info->attrs[PSP_A_ASSOC_DEV_ID];
> +
> +	if (GENL_REQ_ATTR_CHECK(info, PSP_A_ASSOC_DEV_ID))
> +		return -EINVAL;
> +
> +	info->user_ptr[0] =3D psp_device_get_and_lock(genl_info_net(info),
> +						    dev_id, true);
> +	return PTR_ERR_OR_ZERO(info->user_ptr[0]);
> +}
> +
>  static int
>  psp_nl_parse_key(struct genl_info *info, u32 attr, struct psp_key_parsed=
 *key,
>  		 unsigned int key_sz)
> @@ -900,6 +914,236 @@ int psp_nl_tx_assoc_doit(struct sk_buff *skb, struc=
t genl_info *info)
>  	return err;
>  }
> =20
> +int psp_nl_rx_spi_alloc_doit(struct sk_buff *skb, struct genl_info *info=
)
> +{
> +	struct psp_dev *psd =3D info->user_ptr[0];
> +	struct psp_key_parsed key;
> +	struct sk_buff *rsp;
> +	u32 version;
> +	int err;
> +
> +	if (GENL_REQ_ATTR_CHECK(info, PSP_A_ASSOC_VERSION))
> +		return -EINVAL;
> +
> +	version =3D nla_get_u32(info->attrs[PSP_A_ASSOC_VERSION]);
> +	if (!(psd->caps->versions & (1 << version))) {
> +		NL_SET_BAD_ATTR(info->extack, info->attrs[PSP_A_ASSOC_VERSION]);
> +		return -EOPNOTSUPP;
> +	}
> +
> +	rsp =3D psp_nl_reply_new(info);
> +	if (!rsp)
> +		return -ENOMEM;
> +
> +	err =3D psd->ops->rx_spi_alloc(psd, version, &key, info->extack);
> +	if (err)
> +		goto err_free_rsp;
> +
> +	/* Nothing to keep: the SPI is only matched by value (flower) */
> +	if (nla_put_u32(rsp, PSP_A_ASSOC_DEV_ID, psd->id) ||
> +	    psp_nl_put_key(rsp, PSP_A_ASSOC_RX_KEY, version, &key) ||
> +	    nla_put_uint(rsp, PSP_A_ASSOC_KEY_ROTATIONS,
> +			 psd->stats.rotations)) {
> +		err =3D -EMSGSIZE;
> +		goto err_free_rsp;
> +	}
> +
> +	memzero_explicit(&key, sizeof(key));
> +
> +	return psp_nl_reply_send(rsp, info);
> +
> +err_free_rsp:
> +	memzero_explicit(&key, sizeof(key));
> +	nlmsg_free(rsp);
> +	return err;
> +}
> +
> +int psp_nl_assoc_add_doit(struct sk_buff *skb, struct genl_info *info)
> +{
> +	struct psp_dev *psd =3D info->user_ptr[0];
> +	struct psp_key_parsed key;
> +	struct psp_assoc *pas;
> +	struct sk_buff *rsp;
> +	unsigned int key_sz;
> +	u32 version;
> +	int err;
> +
> +	if (GENL_REQ_ATTR_CHECK(info, PSP_A_ASSOC_VERSION) ||
> +	    GENL_REQ_ATTR_CHECK(info, PSP_A_ASSOC_TX_KEY))
> +		return -EINVAL;
> +
> +	version =3D nla_get_u32(info->attrs[PSP_A_ASSOC_VERSION]);
> +	if (!(psd->caps->versions & (1 << version))) {
> +		NL_SET_BAD_ATTR(info->extack, info->attrs[PSP_A_ASSOC_VERSION]);
> +		return -EOPNOTSUPP;
> +	}
> +
> +	key_sz =3D psp_key_size(version);
> +	if (!key_sz)
> +		return -EINVAL;
> +
> +	err =3D psp_nl_parse_key(info, PSP_A_ASSOC_TX_KEY, &key, key_sz);
> +	if (err < 0)
> +		return err;
> +
> +	rsp =3D psp_nl_reply_new(info);
> +	if (!rsp) {
> +		err =3D -ENOMEM;
> +		goto err_clear_key;
> +	}
> +
> +	pas =3D psp_assoc_create(psd);
> +	if (!pas) {
> +		err =3D -ENOMEM;
> +		goto err_free_rsp;
> +	}
> +	pas->version =3D version;
> +
> +	err =3D psp_assoc_set_tx(psd, pas, &key, info->extack);
> +	if (err)
> +		goto err_put_pas;

These new handlers have a lot of copy paste from the existing assoc
ones. Not sure it is worth factoring out the parsing, but might be worth
a look.

> +	/* Off the lists of socket associations, which key rotation walks:
> +	 * the peer's key isn't affected by the rotation of the device key
> +	 */
> +	list_move_tail(&pas->assocs_list, &psd->sockless_assocs);

Probably makes more sense to move this up right after psp_assoc_create()
returns. Might also make sense to not have psp_assoc_create() put it on
a list just to move it off, but that will burn a refactor patch.

> +
> +	err =3D psp_assoc_publish(pas);
> +	if (err)
> +		goto err_put_pas;
> +
> +	if (nla_put_u32(rsp, PSP_A_ASSOC_ID, pas->id) ||
> +	    nla_put_u32(rsp, PSP_A_ASSOC_DEV_ID, psd->id)) {
> +		psp_assoc_unpublish(pas);
> +		err =3D -EMSGSIZE;
> +		goto err_put_pas;
> +	}
> +
> +	psp_assoc_put(pas);
> +	memzero_explicit(&key, sizeof(key));
> +
> +	return psp_nl_reply_send(rsp, info);
> +
> +err_put_pas:
> +	psp_assoc_put(pas);
> +err_free_rsp:
> +	nlmsg_free(rsp);
> +err_clear_key:
> +	memzero_explicit(&key, sizeof(key));
> +	return err;
> +}
> +
