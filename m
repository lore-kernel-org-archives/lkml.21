Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=116.50.58.190
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796724610;
	b=uFy6Rq+9lbgvQuR8uF/F9ZSNVZfa96mLQjfQm6brOdK7njjIjDxxIaG2q7KRprQDzKCg
	 fdpXMSu4Jb1CMPxzjolylevoHOBc+/a4bcWRfcmoxImv61uMclFpdcWHGnfUeE6b0YSGw
	 h5W6jEdlyXnWicVyUWWWx0Yq+qL8fv5PcExM3RBcYu4Dhi2Lpb5yyrFQV4Npz8gtskvkL
	 I0BgZ8MugsLNpukh6W7bFaFT2Vk/dDOlpLsMyT/JAxQMXDiHxrozF6sdAEKNAsbKpsLrJ
	 pflA8IbghqmVK4bfcHU9y+/XwMtg2iLLMiUdhQ+kR37+8PPIsIdRR7pf0DBlcNaqMcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724610;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-MailControlDKIMCheck:
	 X-Forcepoint-DLP-Email:X-MailControl-OutInfo:X-Scanned-By:
	 X-Mailcontrol-Refers-To:DKIM-Signature;
	bh=AlN1Pp0Ba7phPXO7cfdgG/fUnRYzBg69xMsuTdyOmbE=;
	b=o5lP+61YFq4HJqeslgFej541HTS1HvcY2XZRt8C9Fg/ILjlzNmBWy1WGNokkhM84Te6T
	 lHt90hZiUxkUCsacj8nf4mpj/x+1gMEGdcVvNnLrlrXP1HUSgcSwya5ZcHc43dE5OrBtL
	 D0F8YjW3ZBXd3zQH+IXuFLqIvHPm+F8pRxh6jxSfj+1zY3mua7yJ5MQuN4lfg+Pt6W5Do
	 U4Tpd3HSJ+ZGfAnupb9RUftZaubFv/hx/l46JnNBoCxRw8dTlFjunzCJXa5Zt1XUvSGwo
	 GWDS41LxjPJa94Qn1WK+a6Q3zqVzJmEbr+8RWp3UwGci7eaT4m5IS70hTMq1rxQmtZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lycorp.co.jp;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=nqZdhMcm;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b="a+6ENrL/";
	arc=fail smtp.remote-ip=116.50.58.190
Received: from cluster-m.mailcontrol.com (cluster-m.mailcontrol.com [116.50.58.190])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFBF606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=nqZdhMcm;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=a+6ENrL/
Received: (from mailcontrol@localhost)
	by rly12m.srv.mailcontrol.com (MailControl) with ESMTP id 6B8AA4GZ1368404
	for linux-kernel@vger.kernel.org; Tue, 8 Dec 2026 10:10:04 GMT
Received: from rly12m.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8A9ukX1366665
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Tue, 08 Dec 2026 10:10:04 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly12m.srv.mailcontrol.com (MailControl) id 6B8A9uSi1366659
	for linux-kernel@vger.kernel.org; Tue, 8 Dec 2026 10:09:56 GMT
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by rly12m-eth0.srv.mailcontrol.com (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8A9sIE1366525
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Tue, 08 Dec 2026 10:09:56 +0000 (UTC)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f052777c7cso63364365ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:09:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796724594; cv=none;
        d=google.com; s=arc-20260327;
        b=e8/HS9s51Dpo9aUG9iibGDcJwX50yhBT+ObT0zcQAjiyBFy9yyixwRI27/aw4GPG9j
         TGRIf1M+kAG9EJpjtw9RH2OnJ9mAIeuAUkEfAF7LHWiZ4aUcESwWDJJaO6A47KaomxB9
         waFH18v3TaEjdiTgKolq4KU5hukTpbgfv+qrS0D4wN9xh2cmmsyNDu/eebZMJDbQLiJO
         PWvwFYScv1XhRl9d0a3SyXLkEl1pYOWq7wrtb/qxUycM4gKBXf9aQNJyTsXXX6FBMm9j
         JNhBBboCpxxFfEa5LnRULhp7JikO1sSLobd5d52BdpxpKl8ERU0WLoEFH8EqZDkVk25c
         HIqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AlN1Pp0Ba7phPXO7cfdgG/fUnRYzBg69xMsuTdyOmbE=;
        fh=fxd1iLqXbbJIrz8zy3FJjeU2MGNYma3jCdhWowaRWRU=;
        b=gn0grRbcLsMOg8hgmbTZnM0ISHS2/NHTfzcbk9uqSGqp61FsoIih4gUYyxEM0h81ZN
         7D1VkVYVoYt6tknyQod+c/sh+jSJOCUSFYYaOnVDYszIgSNk80E2lwijETNvOZCI8IIY
         RBYT+YAXkLkdPRJJgG1U9nOUS6tQIK2r3jiO5N6d+WtlkmymJE9YEBVU/KnfsMEQiLXt
         yNnYFMe1/FaTi2y+5cgCmS9A86tVIquDd4Gyhvs+lpYn5Yj40Tl9pHZ6zecYY5PtzzrO
         mIyIB7WyRa4baAnbcpdcu5UA1IS6Kh+SvVClELkOI17/G8HHiF+NgSMn6HzmQ83BH8XW
         JTUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lycorp.co.jp; s=google; t=1796724594; x=1797329394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AlN1Pp0Ba7phPXO7cfdgG/fUnRYzBg69xMsuTdyOmbE=;
        b=nqZdhMcmDNVkogwcjrRsc+u9SxTPrys/uV1c27O84G3p9nftWIQsLZb8fEL1GUA5hz
         9Dd9/BmAt4kgIgyYCzajOpmKr4+53DV5aDWI0ntehMsbvLkBtKuE/BqwlvD8DwrDr2fO
         N8fLp6dq7zDOjp4LGCWioHK6+3zyQNzjcO8x6+SZYfMByD0jkBHA2l2fsebTKzAuu95s
         8XtSaYhJ+oZHiMCnjIkClXiYLyAkbUJOHKkbW730Fmriis046VPgnAvkYSA03l+fq6Zv
         mHJHLxn6K8/5yDWMD2ZG8JXtOSvyLm6IEPNGsPC0EhJK40F0pxxyIuXKjnCS5hiL8/hz
         JlBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724594; x=1797329394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AlN1Pp0Ba7phPXO7cfdgG/fUnRYzBg69xMsuTdyOmbE=;
        b=eMhZ9AMpWBbeeFvYddN6zdQTUoYMfn+HQoYbMTyI3U67HA++4hTBg6EW7vNI060o3C
         LkJzsUrwKywo2cuwUp3A+Ay16BfuRVyG7tz2KY9EsCFrn/uCUGVMeykkVdhfAox+WDWK
         afhNuoU4Ve9TutyU80TZSAvEn9IUFRNO/V8M4fDweN/8TSqQKlk4hl1Ckh5Oudynso3H
         wbK8HepWQpZcgYojsipNM/BDvvNAvR8VR4Yuc1rLNOukd+VcWIrD7xY6V6ahNuGK8VI7
         0flVwOGZsvxHK8hAQlEFCWFGfEtd5wqEMnXJJwRvKMwrWGRMKKS62iniFamM1Lza81dn
         Fzyw==
X-Forwarded-Encrypted: i=1; AL+hErHnOuIAPSOW/F1USNq3na0kbQ/U2G6hQbMNeZo2Xvq38MXqEsxjVEm1bCsYWdOO9maAMuq4Pwl1wQSTJ+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJAW8X7GrqCiK6p/iBxJIHuiocQ4sm7Hp1JITTSj6OBvAJ1DxR
	h+r7gJksdClCKyJ9QFKS0P0egUTiMLrvVEtnDy2mnFhxkPnI2MoEHunvdN2ys2NPTfunwx4D5CL
	0HymZxJLkUGhMepY90k1XUsdWkfjk7O4qu/O9aqcY0Ad1QLCDeMM3f8soCf9ZXB/NJpfb3UaCCh
	StZUpFLO4C78hrVPJjRixOqTjCQiAZNincprwurpvpGfWODEA5xQrz6uUVJVNUJCYIeN4=
X-Gm-Gg: AZFdTZdqsBG7ZArD9KmD3SBNHGz4Tb2UB0FkuUbzYWle7hnGx6Emjxd4e9fIZSdGlMA
	xxS9r2D6e4YYc96YsdL21+9qMIjLZFa1LmU+xZfl74v9eDn4Nj4uu381Qxr5907E9DFM1heufKp
	hqsPrt8ogLejjYxYSFy40liU5U0KvYJFdzgaDvibJ87ywWzq7PDp7UoiZRLlM=
X-Received: by 2002:a17:903:32d0:b0:2ed:379:1596 with SMTP id d9443c01a7336-2f1ba131cafmr145342975ad.19.1796724593951;
        Tue, 08 Dec 2026 02:09:53 -0800 (PST)
X-Received: by 2002:a17:903:32d0:b0:2ed:379:1596 with SMTP id
 d9443c01a7336-2f1ba131cafmr145342675ad.19.1796724593581; Tue, 08 Dec 2026
 02:09:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207102116.70518-1-kenta.akagi@linecorp.com>
 <20261207102116.70518-2-kenta.akagi@linecorp.com> <20261208091643.GC1483@lst.de>
In-Reply-To: <20261208091643.GC1483@lst.de>
From: Kenta Akagi <kenta.akagi@lycorp.co.jp>
Date: Tue, 8 Dec 2026 19:09:42 +0900
X-Gm-Features: Aa3M54o0AcbSVnRGOLh0yI7ZCjBWCqgnbhtnIXvgxtYpx8AecNongYIbsAoGO_s
Message-ID: <CAHAfc0dHo6JmatDrVRJcaDX4H8HAvFQvy=GO4a36XyuGO76jtw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
To: Christoph Hellwig <hch@lst.de>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
        linux-kernel@vger.kernel.org, gerencia@idkmanager.com,
        mlombard@arkamax.eu, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MailControlDKIMCheck: cGFzcyBseWNvcnAuY28uanAgW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjcyNDYwMzpGUEtleTEucHJpdjpzacCqYN6mGKOScBfBBhx5eWpV9VSZhDt7gic3MrU7HvvV+dxpn9bb2q2fx6PV2PeTL/7PeCDVA5Fn0pYY8IQsDguQjXczs4FZ7XiyOpjMQ3MjSWDGBz9dcK5YD2yzYVw+rLF5ih/7+mulFtZ3JvEJAo7P0kaSE9LNZLoeR1Ib11c7ifUqkxYtfuppdHtbnhi6++eH6v40Kfk98qdcrklwHilkZleSisV7dIsSNDqwG6Efu6gGeEmCdQSN/4gHiAaDeS19VgXf6tQsqlcMfIE1wFLClPt43Omjif4g9Z/YebdZVJr/On/dxv891VzwDlChBgG2gcWaUjheQazV2HS3
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.214.200
X-Mailcontrol-Refers-To: 6B8A9ukX1366665
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=mime-version:references:in-reply-to:from:date:message-id:subject:to:cc:content-type:content-transfer-encoding; s=fpkey82084-1; bh=AlN1Pp0Ba7phPXO7cfdgG/fUnRYzBg69xMsuTdyOmbE=; b=a+6ENrL/h8KQ1hS0jIKKXpnEKfBPOg4y/ka1PL1FEleyT3ecA+lPg6nza/1HrvseQQRyKSf56q4Ijv0U5lK/SeW3IWoQWjkXPWZhdFCbsgEzYoDvd8Lbvv23MbzqvgvS8cwMU75DOP0mK1KX3loJfDr5ubUBbCGjYghYOI0Szquy9KYObZd3iL5Wm5xmkC+D0PSbJNWQCBwQ+B1pu5ImhS1a+foOKbBp/+zz/1PlfftEP3N98BobVHiXElq2TmHliSr6IMivFrg43M5OmXGR/EJcZZWg7P4JSdKgrtofhCPz1BEqUNAtLuhp3yF6hLFxaYFjePWRNtYVOwFZmzSzAQ==

2026=E5=B9=B412=E6=9C=888=E6=97=A5(=E7=81=AB) 18:16 Christoph Hellwig <hch@=
lst.de>:
...
> Can we please calculate the NVMET_TCP_MAX_MDTS based off
> NVMET_TCP_MAXH2CDATA?  And also add comment on why they are set to
> the same value based on your commit message?
>

Got it, so you mean something like this:
+static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
+{
+ int page_shift =3D NVME_CAP_MPSMIN(ctrl->cap) + 12;
+ return ilog2(NVMET_TCP_MAXH2CDATA) - page_shift;
+}

Or would something like this be preferable?
+#define NVMET_TCP_MAX_MDTS     (const_ilog2(NVMET_TCP_MAXH2CDATA) -
12)  /* 4 MiB with CAP.MPSMIN =3D=3D 0 */

I'll also add a comment.

thanks,
akagi
