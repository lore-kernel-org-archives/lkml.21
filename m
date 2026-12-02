Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185280;
	b=rqgVJfbfY/5HJg9Y/NvBwSBHHOja5hEeR+VLjbLTx+sdegf6sF09YFo5gBnjfT3jiB4S
	 pFuPgb0QnrLO7I3VKuUKlgZmlkghPQmhHN77wSK2sDtvD4vF90PVhp+hwXrvqc3c4tJmW
	 FJDugWuyFLsHfRBlP34jhviSQzIDuw5jsHKsttZ6BKJBCTfAuPVHHz+elGvYAkpXZChAd
	 O5RX+f7VblPffiSqK2pZPuIpWsz6GHlvj99NaJzg1lMLPprvxNBboAcWmrSiFwMX5dIqZ
	 CXQGS2355UBtSldXySR60WFNNJ1CCb0hZUXG2MLIvU1iLJJGf1hOLom/CEOEYC7w8qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nnPOPmHTqoQTionQki2HbOH8swHDZkwJ0AKF1ZZBd38=;
	b=kk3zMBb+HxsmdUx8P8JfXISQaodPonm1xo+ZywH1ApJgi6Ex0u3HjtTomzGNu9pxbWm9
	 a3Y6NnvnaST0oqc6xA3yDM3Hinp77ZxK8qYlvdRWwfHY2kvG9Y3YdEQt/VNQlgimD5C2Z
	 ot5r00kbIeWf6flei9AdHeGUwkdfGQQjRi+FbR3byUUMiURVNePcBFonevsN0OlPXdVj5
	 FP9Zd7mO9swbsLiC+jOXM3EnaUTNx5YaYC9i7XFwd6zwIO/9GAIpfH7txSOuVbdbRVfh9
	 EWWPPwVVzGP7GHGYMhNwMAlfoMZenYvOKPqUB4Mls1BP05521o8y93f8C6nh4Lb37Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=LsZDlmKH;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD1E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=LsZDlmKH
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f03920c4a0so76328325ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796185279; x=1796790079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nnPOPmHTqoQTionQki2HbOH8swHDZkwJ0AKF1ZZBd38=;
        b=LsZDlmKHFNn7BNAkNQk5CsNTuIZ0oDZ5O/0rN5OLAYPi+OR9vQfYBtTimbdzvOHVWQ
         AAGvgCoyaDJjuj89ayR/K7h2stS4ZRFgbj/hWsGw6Kt1mTYeTxKB3KlvAJcet5xgzeO5
         Juiti65Bc064v+Gv2+fkb972LLxNyk8obfZzA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185279; x=1796790079;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nnPOPmHTqoQTionQki2HbOH8swHDZkwJ0AKF1ZZBd38=;
        b=tUp42c/T5g4OVvOr+67tdYL99jbb08X8FyCo0M7gkTUfDWt+fNlzwm3Hn+odKUg69c
         99yaI3bodWEvHQe2AdQpbkJcT+IVCRTJCGkkj3ZwGOcicubfZbYl0XY102bgYcKxoPvP
         A7Cp9YmRTv/J1ozC9/Rtr9sbGjLqr2qUka65MWh5buM0zdeddE8poUZOgL3sxLDp5U6J
         hPfSmeeKndo07n1pLzXDtvUxYCer0r+pItFskOp5tkvx+3y/BS9xogBqqPYhNWiqnzCT
         +hgASxUCkw81X4u26q/a57BEzRFvN7fEkYg4ZULmHMgIYMPSADOtwZnV3WnIHNEbNNog
         iaGA==
X-Forwarded-Encrypted: i=1; AL+hErFKYaZ0oTSdKWcYL3idYzcmd/RrSYjjNffafG3oLGgdRMjtaH+RDNMs++8zkRy9kV/KMcxylepDxCcWRw8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SNnW+igvdyv07wehzkzHAu0dp8KXmicAAyXz0K9iTgkXlTsDu
	j8G72j+qbnny1Bqo9JjCQjDBh+6sEadODhZ3kCpPrDGu7IwPE+McqRDbunbqNMnPxWVtacFo9sK
	gwQg=
X-Gm-Gg: AZFdTZfWrWrOvbPiR/V/9WnK5zresS3sdlhKjd2h4JOzc6o+Ufg4xwfDA7uRCj5LwwS
	2z5JpuuV3SPR5sfXCpcPCg0/zQTZzQYA3a6unLX8YwcrpplWzkcv14MzLZC8JNzWgRLEtN9Un5N
	H/LuDKHeBEKhcUvlt2ry1I62kCaPujDvd2PBxI7qXwbWzyYYb3tmjjgb3tRg17HHrnTqDilT3ip
	XCGPduOkaD6jRLg/cxy04Txdkfc6OGErk+UgbuGt1iwp9rjgHjyhe0FwqIIdMuUMbxX7t60UWLt
	ErgHOJMXQL7+giSqmMyFrEj7Wa1ME6XJGMVpIEzyUz1ru/nocF5Iq53QIiKf84tGXiB91+8Haio
	ltwHM8bj+0UUPG9xwh166w9Y4w7ZcHSQYI842ktfu1dzGQ+luSSM5rfRMpUp4p+U2+NF7OfFgrq
	ESyuvj26myUi23AZpS0NK6Ny45Z9pNz5FVItT7TNKvX8BE0lnE0P00qPZJw7OXSSvLjwPNyIqaV
	9NWjLUdpKV+z+Q++zwlqHlCt6JF/6U1GbxP2E9OVejy0SET+AP9LnCm8sNDdn0LJaz82/Bg+hg4
	dTaXrYGKEyp4ggXPcYtY9/cKv6JhXHJG0jD+fgGlvpHSYFs8AnQP9q2+NH1iWnGB5g==
X-Received: by 2002:a17:902:f54c:b0:2e6:1828:59fa with SMTP id d9443c01a7336-2f03f176781mr415560985ad.18.1796185278857;
        Tue, 01 Dec 2026 20:21:18 -0800 (PST)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com. [74.125.82.171])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f162738c93sm22568875ad.43.2026.12.01.20.21.18
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:21:18 -0800 (PST)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so7146262eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:21:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH6cc3OO0iGjXd1CWpHokSOJkYTQKu+KiQ4QOYQSES1YvPvCiXWXrthsJGJMqY4YYkVQO/OScB9+M7gfSY=@vger.kernel.org
X-Received: by 2002:a05:693c:8083:b0:376:6530:248f with SMTP id
 5a478bee46e88-38570a3717dmr45238671eec.24.1796185277155; Tue, 01 Dec 2026
 20:21:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201112707.644513-1-jason-jh.lin@mediatek.com> <20261201112707.644513-2-jason-jh.lin@mediatek.com>
In-Reply-To: <20261201112707.644513-2-jason-jh.lin@mediatek.com>
From: Fei Shao <fshao@chromium.org>
Date: Wed, 2 Dec 2026 12:20:38 +0800
X-Gmail-Original-Message-ID: <CAC=S1niOQAzh7FDe5PFK8fpUJqDWkTzqf-03c3XLKyiNX9jWhg@mail.gmail.com>
X-Gm-Features: Aa3M54pyJorkQXbHYK8AAg-inN56YZWVjNlmKJ-osEY-hKYAcMm6T0MVjLCABKo
Message-ID: <CAC=S1niOQAzh7FDe5PFK8fpUJqDWkTzqf-03c3XLKyiNX9jWhg@mail.gmail.com>
Subject: Re: [PATCH 1/2] mailbox: mtk-cmdq: Add mminfra_offset to the error
 resume address
To: Jason-JH Lin <jason-jh.lin@mediatek.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Paul-PL Chen <paul-pl.chen@mediatek.com>, 
	Zi-Hao Huang <zi-hao.huang@mediatek.com>, Olivia Wen <olivia.wen@mediatek.com>, 
	Chen-yu Tsai <wenst@chromium.org>, Project_Global_Chrome_Upstream_Group@mediatek.com, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 7:27=E2=80=AFPM Jason-JH Lin <jason-jh.lin@mediatek.=
com> wrote:
>
> From: Jason-jh Lin <jason-jh.lin@mediatek.com>
>
> After an error, cmdq_task_handle_error() moves the thread PC to the
> next task with next_task->pa_base >> shift. All other writes of a task
> address to CMDQ_THR_CURR_ADDR go through cmdq_convert_gce_addr(), which
> also adds mminfra_offset. On SoCs with a non-zero mminfra_offset (e.g.
> MT8196, SZ_2G), the thread resumes from the wrong PC after an error.
>
> Use cmdq_convert_gce_addr() here as well.
>
> Fixes: ddb5d0c941c6 ("mailbox: mtk-cmdq: Add mminfra_offset configuration=
 for DRAM transaction")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
> ---
>  drivers/mailbox/mtk-cmdq-mailbox.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Fei Shao <fshao@chromium.org>
