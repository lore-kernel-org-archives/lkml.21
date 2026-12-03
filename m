Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315498;
	b=n+9wdK5aweAMa9oJHxO1zSvZFdLjICZ8HK51QMAzqIu+ApuD0k7S6scPzI64y1AyRnfM
	 AmJOu1h29c1I6DgPmu/+k4apHIJsbYPlzwubKUgj4kGxe+x4jemOcXeGHx/u+8bD9YY7D
	 dMYDFTYQxUajecBebpka9sTkciUuzAX2TQN/qEhHsPeo6TnTEiOX0/KI0D2HycYEM9JK5
	 7jeiCYVFG0OUJww3RNrsUg84yBx5Cjzq9P2DaT65yvLVCwbC/pAAX9zajbrVJlYDnA0T6
	 IBz842oVtiC0e2rnlnm4XgSlAXUfrAZp0Azakqj/8YR6TC5kEay8nH++klYKfhB9Q9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gF4haY2GV+6iufz9STfQlAOSsDHLAw5pEZUtWv1sJoE=;
	b=QGXx9Z59Kf3llw8iSfCSp8uMDxRpRFEDd/c/TpUvjAkqz5xibCOX7aSFOav0ckmsldDU
	 +w+jYSdTbwnDtUmEC4MuDVO8o7jTwv+V7zqHQL33dlQxiz8OmlEiTabl13CbJsiUzfimD
	 FD/c8OYhe4/laG0xibqjq7+rRZV/iiAjfOu9D5jh5keouPupFRDwVIAGdGO6KxdE6wV3l
	 7x71pqz+k68hi4E5BOzvyhkdYfosO8B/W6qYiE1DFGo015L+MvuV3FOzE+EM8EZSb+qaY
	 ajArHsF7FvOLCjzFFls3zxYK/OkiQFr/8/3H3xihux2BlHFSvJ/QsbuM2q1d85d9c9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL8lyFpp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5283D606A33B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5283D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL8lyFpp
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b3402105b9so106413137b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:31:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315497; cv=none;
        d=google.com; s=arc-20260327;
        b=b3F3iLaYhgR+W0VgC0CjZuPmhRsi81229KDaeHO3uTDQ27QBgqjRpXpBneIDWYHTAI
         UjA3pnmnBALjLUSUHIlHIgm6tBG35jSEYMCtCq7gV5P+5FctqYga0hMS7LQOylfus7qy
         aSTB5NowrId/toVlQkA460Z0QFvphJw8BwdA9P8GfK893P5/6+P0OxCh05mEA24n48MF
         Oqbm7WTZt3OW8F+7lRQeknBX1pKKHEA+K7zpSvUvsnwViVOLZPbrvsy1xU6LyZ+R/2tP
         Sfh0LxS5V2V0U0LwRBdP4EvtPO9wXBdcE+EjyopDTB6KICj879XNJpay94BgHROUBg5t
         MpPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gF4haY2GV+6iufz9STfQlAOSsDHLAw5pEZUtWv1sJoE=;
        fh=2QiVpfBoGQ7Az5w6SjyUb5nc9KG8u+ezS0v9fAOTixc=;
        b=OqrvbgUalTyDmYHl2xSUGDEizwk8+kql4DAVpvcLKHwtSRFyvj4b962acyKi3YIZud
         0TSoAIWjl7DECnJKZxqyZ/IUqCLnR+BlZ0ungBTawCshl023BEswqj7WbXta9/7GHDjr
         /MJz39sYSbITruXwrTKqraYc9uxk1+1zZ/mD+/Uv9vZSqr60uzKz3tvGU8uTGpVA5lEH
         BqJUHl7aoVM3NQ0lkjqxs9REJ/ZMQ5D30snVCGkcXu436HZyojqwgYgquKEKxIxno87V
         OKpUnbbqW6SwFGEMPcAJ2ZLP5Rq757xKbwZfdKi+HZzAfo40XUu/qc5WJl2dbHcpC9RO
         lBMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315497; x=1796920297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gF4haY2GV+6iufz9STfQlAOSsDHLAw5pEZUtWv1sJoE=;
        b=yL8lyFpppxKcTAivZbsn7sQiY8npgPaA8pjt/EDUn6c9u2az4UeGyWZp2cPnqNaWAN
         KH5glWMHJSxVXlmSprRvtHEunKtRGSFScLfD+4CQM1plV1HZ3gRDqTgzFiFvSWA5qR4+
         uNjv/wFISFwWXi8tdEvEHia83LE3bhyDxUK2zokJ1mkBVh3g7GEEgP7dmu54x5l4MPpB
         2mscAIu8UDxEdMj0p22q3CV/83mPzdwqlERCkE4taaW3GqZvvOW9b+6zLBQeCziOM4hB
         oMFO+5PY2wmY5AdAriiathw5N1rVUdTzp6qFw6B6HgP9v4gKsS57wGdhhZoOQZPj3Vtl
         LK4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315497; x=1796920297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gF4haY2GV+6iufz9STfQlAOSsDHLAw5pEZUtWv1sJoE=;
        b=aFSTqyfXN0TqgwXltrl/DetagPZL5t0CBF4K2r7CJ7fmp5k0ZJnZRMyM+TsnH2OxMX
         UWq3KH4WLlKraSDxiEzdY1b5LvcjzYHv7nbviCTyyg1m2JkQdif9BzhcJu1M2zCkdpJ5
         esiY/kNlp31Nwhj29U1AVCbYe6mVg07d/BjAC0yo6imvQdjlslpq2jMrKkXoM8y5VYyH
         ARGtLay/sjG2k1rhXtGTxo1ylqYkn62jFy17OjzksgMM7SrS0MGlmJxu5DU1Sj/XWkVN
         T+WP7CugH2zlvWfKl+LQcoEeaBLJ8tdAghzGKUvjfcU9BjyJ4b47XxYHIiLz4CdaSlts
         98IA==
X-Forwarded-Encrypted: i=1; AL+hErEOcZNr0mwrFIC7rDJre91WKD79GwzmuhVtKmtCqX/3stkkdd7h7yGDTJJGofz3JZZs8jFjhgnAcWF93Iw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dr8Iw0CNV0DHUxPYGFM7fjAj9Q0ShnndRKLME7vz2m/VLXCox
	uCsqbgQ9YSarIJXeamKkGtuWsCD6ZNwAUeBOn3x4lwRrH0CYUN4xcKr4PEKRMulCth9tRX8DUyS
	BSbGzPwhYTICTiXYRmZLMl0bVtOd/mEU=
X-Gm-Gg: AZFdTZdH35XXjNLpVwpg3aiJHopFMaKSfK2QKf2t4NrKRtTSfSeO7ixt4AC8pJ7fgCu
	bp5vrywh9UvHsCruEAGmUsLQTX/HlB+2Di8cEiVU4pDsEKzOCPUN/5Ue1upO/z6Yf84G2+NvaU9
	qXaCL0ytn3BhUSKIoCcNdFkMfwGpaGbnLkMOAOfLp9zJkjUQ++3UaVmqJGDwYW/TQIPabStIC7X
	PRpajx9AHuORE9L6q2hzvbI6oyjsMJAimZWMvfM5VK3i+Nc0O+x9oB5dcLiKtT8p3WbkW0vh6qe
	P3y7Vh5f9IY3prRQtb4ToqKb86Z92+mAOC1IFkX6r9/jvPpNEmz/nTZvuY4+Xm8afE6fN24DBMf
	hXwKsqgCvh2yU3haPhiVTgpudHq8LttpntFPQcf6bY1YXegjAuoZtUFS7BDfNESFxNy+bstt4PC
	9uvBcY4Mtx4+rdUebeouJzV7pjapIC/gjbSY8X0p6F35v7CBCS3TcIysDN
X-Received: by 2002:a05:690c:c9d:b0:8b3:25ea:62c9 with SMTP id
 00721157ae682-8b520506d59mr182680017b3.90.1796315497069; Thu, 03 Dec 2026
 08:31:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113030556.75484-1-cochcoder@proton.me> <4278a9caf4dc8e949092452c141a5be465ec77e1.1794550328.git.github.filter194@slmail.me>
 <4278a9caf4dc8e949092452c141a5be465ec77e1.1794617024.git.github.filter194@slmail.me>
 <9d9d37680044266dbd1d6919b08564026afcd87d.1795528595.git.github.filter194@slmail.me>
 <6aff9cb5ebb1f1512734d5ecdac876a2cc0c86bc.1795650070.git.github.filter194@slmail.me>
 <6aff9cb5ebb1f1512734d5ecdac876a2cc0c86bc.1795807576.git.github.filter194@slmail.me>
 <20261201022855.1483888-1-cochcoder@proton.me> <cc_eWVb52IQdXnxLLU41pTakc_Ai3MNl5GojHicsQXByqbzydkq3UIXxF1eGFyUCwYhqeLWwit5ZhvZoWkRNfh5EvN-RSR6QSMuus1jM7e4=@proton.me>
In-Reply-To: <cc_eWVb52IQdXnxLLU41pTakc_Ai3MNl5GojHicsQXByqbzydkq3UIXxF1eGFyUCwYhqeLWwit5ZhvZoWkRNfh5EvN-RSR6QSMuus1jM7e4=@proton.me>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 3 Dec 2026 11:31:25 -0500
X-Gm-Features: Aa3M54rbsRAjXjUOIZxUKQuJynMvDWB0c-lNhYLQNeBI7g3aCYzqD-XM7WeyVz0
Message-ID: <CABBYNZLbuKitjp7wbPAkQydrq8AprT2Cw=GYho608Kpo+W9FYw@mail.gmail.com>
Subject: Re: [PATCH v16 1/2] Bluetooth: L2CAP: Restrict LE credits to
 connected CoCs
To: cochcoder <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Dec 3, 2026 at 11:23=E2=80=AFAM cochcoder <cochcoder@proton.me> wro=
te:
>
> Hi Luiz,
>
> Before I continue down the path of repeatedly trying
> to fix the security issues Sashiko finds. Is there anything
> you have a issue with how this patch series implements
> the changes? I'd love to hear your feedback.

I think I already commented that adding a work for security cfm is
going in the wrong direction, the premise that the credit update while
anything is pending is wrong, we shall only process credits if the
channel is established/BT_CONNECTED.

> Thanks,
> Kyle
>
>
>
>
> -------- Original Message --------
> On Monday, 11/30/26 at 21:29 Kyle Pepper <cochcoder@proton.me> wrote:
> Do not let credit indications change fixed channels or complete pending
> connection setup. Validate the channel state and mode before accounting
> credits, checking overflow or invoking its resume callback.
>
> AI assistance: Codex prepared this attribution revision and assisted
> with validation and commit text. Earlier revisions disclosed LLM
> assistance for the credit-state guard.
>
> Fixes: fad5fc89594d ("Bluetooth: Add LE flow control discipline")
> Signed-off-by: Kyle Pepper <cochcoder@proton.me>
> ---
> Local v16 validation (unsigned review only):
> - GCC/Clang ASan/UBSan: 172 expected outcomes, including
>   50 mutation controls.
> - GCC/Clang/ECRED-off W=3D1 objects and sparse pass.
> - Smatch retains two inherited diagnostics.
> - KASAN: focused 16/16; full 137/142, with all five failures
>   matching the preserved v14 baseline and no kernel alerts.
> - Strict KCSAN: 16/16 focused on the initial two images. First full
>   run panicked in move_linked_works / queue_work_on. The control
>   panicked in process_one_work / queue_work_on.
>   The second control passed 16/16 focused; its full run
>   panicked in skb_queue_tail / vhci_poll [hci_vhci].
> The sanitizer guests use separate test-only workqueue changes.
> No v16 remote CI, hardware or PTS result is claimed.
>
> Changes in v16:
> - Return EBUSY from BT_SECURITY until a latched SMP result, queued
>   confirmation or link requirement restore has been dispatched.
> - Return a deferred ECRED rejection from BT_SECURITY completion and
>   consume teardown's duplicate socket error.
> - Answer the whole deferred ECRED batch when the peer disconnects one
>   child, so an accepted sibling is not left without a response.
> - Count accepted-but-unanswered children when rejecting a reused ECRED
>   identifier.
> - Wrap validation notes to fix the v15 GitLint B1 failures in PR1250.
>   https://github.com/bluez/bluetooth-next/pull/1250
> - Rebase onto current bluetooth-next, preserving upstream ECRED
>   key-size validation and the MPS-adjustment removal.
>
> Previous v15: https://lore.kernel.org/linux-bluetooth/6aff9cb5ebb1f151273=
4d5ecdac876a2cc0c86bc.1795807576.git.github.filter194@slmail.me/
>
>  net/bluetooth/l2cap_core.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
> index b8c85c478..6ee19d98f 100644
> --- a/net/bluetooth/l2cap_core.c
> +++ b/net/bluetooth/l2cap_core.c
> @@ -5469,6 +5469,11 @@ static inline int l2cap_le_credits(struct l2cap_co=
nn *conn,
>
>         l2cap_chan_lock(chan);
>
> +       if (chan->state !=3D BT_CONNECTED ||
> +           (chan->mode !=3D L2CAP_MODE_LE_FLOWCTL &&
> +            chan->mode !=3D L2CAP_MODE_EXT_FLOWCTL))
> +               goto unlock;
> +
>         max_credits =3D LE_FLOWCTL_MAX_CREDITS - chan->tx_credits;
>         if (credits > max_credits) {
>                 BT_ERR("LE credits overflow");
>
> base-commit: e0e943a9dbcd7675652e2900d09e8595f28f724e
>
>


--=20
Luiz Augusto von Dentz
