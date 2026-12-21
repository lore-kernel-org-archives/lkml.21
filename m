Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797869906;
	b=kUB/ouKAAx4CEPHWmBEpxVSKSrk2nYQ/EUEdwa5UifrnMi5xuLQ+uuEr4+pp9S1JBdmD
	 +279bJUexeWFC98qpupKP9Onj5CZFyl6QPAoE7k294v0YgYmdLC3jl14/p+790rA63TTE
	 u/NoSIuHnP3JSDd6Ks38nDAVTzvW+jgnoOS6jFc8Lg24BEOcF1PhsBvKJEgq0szBT4iBH
	 3JXTImX15VW5UXbER0Vi6nRsAMrNEoCoRY+xes/RVyTrPQ60aVUe0cjNUjoYvuMaEsf+N
	 hS3QBczAkoGyyEe3ojIbBUfvQcgtWjz/XnNPyeAcWklBiCQ1s7qxZAgmaN0EliCIx1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=u6y8R1pxTPsTRdjUHD/Q+LgaTKN3HsgGaVbqn0/xNSY=;
	b=StoQ+qjK6ZvIkQsjiibduws+N6oGi+VWhOs/ZF8OVFfU7MTEawsumDKWGA0627WBIfym
	 74gPkZA2XfxdaA8TqQTpaTglxKKlVooFbEIRmf9Ly2CN+3hjT98n4hJDGLslT4Klv8oMG
	 8HnF/s/pBrDXObAgWRyD8uJUAcDMDwQrh7QVi5uMegVekatNyv8MoVIxmv6nzcu4qbBBo
	 dEeUXvUB36PMez7HMrswoDRMuZhl8k53ux7p1zwT8R8HR7COdaLMbGh7CWJizHZlV2lOU
	 YYvzdmqaNou7fLnTk1/mA83KvhVlubXV2tu4EiNYI8PbSsg9uY6I507XTcb+ESN3z7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvUN+lBy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60ADD606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60ADD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvUN+lBy
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-734e9f2ab98so580939eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:18:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797869904; cv=none;
        d=google.com; s=arc-20260327;
        b=km4ymxjhPFr+Q4SQlcPbgzJs3T27qEqDVLzb06b8Ef0cknxpVaNhHVaIZ+mEcZP6Y8
         HYE0HK5YMWdZq00B6nUzThbPvCV3gKw2FhIwGDT+NWSwNHUGsjU+9Yj7HCHrM1RLWV5q
         YDAXvAAmxKCOwCj23Po7UsQNbJ5GRDjBqJnYXfgSianFT+bBV31uzF83YreOvJxCZbdL
         BIfLi9oAjPkhadYiRUuERZlCwNBgs1f8yPiA+g1tyd/vd7qciPNCEQ9uWrPkCuhV0mm0
         rBV/HjIL4HnJKR0zfSxE63DC5RnR9rf7RPWlcH6noVgNV5+hcLUtn2tED9EnfH8VWNxD
         +MRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u6y8R1pxTPsTRdjUHD/Q+LgaTKN3HsgGaVbqn0/xNSY=;
        fh=dyRBDpg3M+YULNmC5Vw4cimaRmMXs87uPUEfz84BTdI=;
        b=WTEEdZkxLJJHLm++hh8zXDUvioMSpR1a9cC4Gb3rAAWQ46aZLUXEYi7sTGTqZD9GcG
         Gsw6JnEPZfwUrPq7dlq/AD3iwK/8DJ7Bw6j1l06WcKTEdMOHovCkOLjuUezYJ9vUfR2D
         ECLDTNrJnoMYZfenZvMGOirkCNYi4rF00qiU6wB8g9V7p5I2Y4hIm688/WcwMyOlFnhx
         i/KXBVfdwoB3hz2t6gFhEP7LNdDQxNR5iSI/UvxnbdkR5kpRoXS1E/MH+mAiXruhZaf7
         QUVV1wXBgSLxzP0RzN0oVxaXOP3XWYC+PEHQXkHYtUt2jpptdu6nmg9M56I25bf1i9G9
         uwnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869904; x=1798474704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u6y8R1pxTPsTRdjUHD/Q+LgaTKN3HsgGaVbqn0/xNSY=;
        b=SvUN+lBygDJ8YXQn2Pd9EOttCMYaDJ09q7Ohz8Nm0c+NImerNvnO5WDEC70ghsG5rW
         oQu6VBec7V2QKpMfJZT0kQsHUmaiOGZT7+bDXjgrbo4br/PlAYnLJnEpm54rsFxhNzN/
         loom1lLDuUNAgr0S6UB8zlh+iJEzlgmv3Tx0kJsz8L+3STbsSQ3FIKUlbl5s8yRUrHSg
         GsHvnpMuNJhm8bNMWSDfbelFwcGvykWP8BLtGX53g3Kg5MRA0sCc6DUyFq1ZYWK5Svse
         JatzlFbsQqTEAhH3ymjj0dC7WD5GrBytLnFoBGDPW/GsHJ5faYmT3+n1lXbd21MX8O3P
         G/aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869904; x=1798474704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u6y8R1pxTPsTRdjUHD/Q+LgaTKN3HsgGaVbqn0/xNSY=;
        b=ID5o9vjeoIluxG+6sxvJhCQ1tqauw8zlLFUhTUdM9YQzIFSK1n46fYbI0ZL3d48kp9
         Pep8Zk4xhSmErO3L57uuhq2SPCfFWImNU+PLfWDo5JwF1LYURvDzINS4ADDmvUQ6qjQt
         lsCL2l5vLKsxr6IR18iOe2bJjvZS1hfgAwN3Oniqa0r9NGACe0ItNsgDoN7SgaMtdneA
         JIjgTT/GhzyCqeEXpQguzZQG7BANMxZnEI2HpbZjM/m0v0S/3s9EDPJeIj2RLE3NO0Gn
         CGnL+Nq09KrSwKe0F6gAuR4jS/9n079cLYpjiWxf1/iVOHWmvl5oCr8+EKUGoC8gS8IU
         cXfA==
X-Forwarded-Encrypted: i=1; AL+hErHlwKW/0lxNLia0QKXCGeQf/hFe+C1lpdsOa1cWTKWau+bBorJhwvZoXpupDsZA3Tu5zuq1C6uxPZsHbiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3wTCImZKFKH69yv0Yf+kFJxlLRHbVoV90OpYSFw7xLYdJD1s4
	vDHFzbEZEmWUvqEK9pf/VRAHKa0tiVU/eZPbxenIwlFH37w7YMIdFkga3c+NmFcJ138j7rgDx1t
	UMc9swPDR84/vjBAcT+FuWWyJWtK6yT8=
X-Gm-Gg: AZFdTZdkh6uKD/6UWlDwX9n5HmROJ1EFqsIchm4U+kCq/e3i7WAVMlWbTGhnwHy3XVo
	qUmLHx5hJzDVdK0e6GctgJ0kX9VQcDxS1vq+qULGBm6Fjv9mWjAkboGjny9PzgOmFSDvuzzMDG6
	AwXl1dMrddOKsa5tzt11uYjCYomlH1NVf5XJK4QRcRhNfNj8lWnQ9fGM1d0BJcJJnTKcWKsqEs8
	5kEH3qDBVyuvwWZKo1grR7O5pSiXP+IDt71lr0twMd172B/tfOow54c5C5MATewoGKEtGpOXKol
	JmXAoaW6TKqjjVLeABzJJQidreQGB3rMO4yZwCMSMeT5PF1y5QRTyyGzjm6inaiPOVIbyLxmgx9
	TpbOoJdPpmSD1V85wjaomFYNYzDpLk7vByC2dRKUyyXBAdS6N7IjyAMCw/mqhBKwlpKvgX24yv4
	5XcJNju3mwXWl6F5Y5JA==
X-Received: by 2002:a05:6820:1391:b0:71b:3f6d:6144 with SMTP id
 006d021491bc7-72ec79b0becmr5691407eaf.32.1797869904247; Mon, 21 Dec 2026
 08:18:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218170857.156953-1-paul.cercueil@bootlin.com> <20261218170857.156953-2-paul.cercueil@bootlin.com>
In-Reply-To: <20261218170857.156953-2-paul.cercueil@bootlin.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Mon, 21 Dec 2026 11:18:12 -0500
X-Gm-Features: Aa3M54pOKR2UDrzHdHo-4-luBBz_llhxI8gNm0DZWHpDs9tzR12tY_sV89P7IVY
Message-ID: <CABb+yY2_ivGQFXo_2tKgHVzPDfrE4Cjm0M1zmVrqO3UiQi8OnA@mail.gmail.com>
Subject: Re: [PATCH v12 2/2] mailbox: marvell-mhu: add Marvell MHU driver
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	Sunil Kovvuri Goutham <sgoutham@marvell.com>, gregory.clement@bootlin.com, 
	maxime.chevallier@bootlin.com, thomas.richard@bootlin.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	George Cherian <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:09=E2=80=AFAM Paul Cercueil
<paul.cercueil@bootlin.com> wrote:
>
> From: George Cherian <gcherian@marvell.com>
>
> Add support for Message Handling Units on Marvell OcteonTx and OcteonTx2
> platforms. The module uses mailbox controller interface to provide
> communication between SCP and AP using SCMI protocol over a single
> shared memory communication channel.
>
> Signed-off-by: George Cherian <gcherian@marvell.com>
> Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> ---
>
Applied patches 1 and 2 of the 12, onto mailbox:for-next

Thanks
Jassi
