Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455588;
	b=TgAk1kZ0Fw/lyEvRZsxNc3OaUDvGC/UL+SvTE0N24XJ0mXoTPXou+a8RBE5/+H4Bi9Ct
	 KBbMm9flOoJNJTvpAJapGJuW2uUpgq7v4r+4uzI4H6n2/E1UqnBAIz0P/+D7FwXJ849BA
	 UtdeWGamjPwalowOAg2ITCT4Yna1nMKdrRm6pk5GZlVeUheXD2kiKziQNxLizgrMNAqtp
	 5M6hgIL3NACfNe/CsJLKcEH9nuC8xvcOWvZR+3FStSfwAoyEfUgZLn1DAVLBUs88e3Pjb
	 1DfWAO1RoOwSK5vJzIWQxwIFONpx6icED139vd3M5wAEtN2nri7WFGYdguMA4D3XKbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455588;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RU00LDHmZcdAfn9bpfUdf68uAduNnqEdgeSRy62Hqes=;
	b=LKeOzzK65s7TDZAxbZxnHVA4i7sQFR4YYUMl11hmsvKePAeq6gtxvUnqTceToK1tA0RB
	 b3crosOIwokMQFzYx6rE3LLfRBJKCPbce/7IJKVgILoWqISWiJuEP0O2XANPC3n/ZkM2Z
	 9WdJ3BxV9b1MJv6P24J5LfeZ0O+ICFU2gs8YgDFLHt55n4LMHvGCPZCrDGNGyht127Rxq
	 w+UHVFRLi6MzmXD+7JtsbZXn37nkE2rR6ppY/pvamUg4FfTxQa4KqafQ1UPYFLCHk3X2l
	 fs5r551DYiBD8xUInkZYvcpZwUbwZi7JicLDWBBPii3z9/v9KrzPxnioYeE0AfYU7Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SIE1/uC4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAC6606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 07:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIE1/uC4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCCC51F0092B
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 07:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796455587;
	bh=RU00LDHmZcdAfn9bpfUdf68uAduNnqEdgeSRy62Hqes=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SIE1/uC4RChMqcLQKZuxZ9qr7wTmvCre4WpKL0qHdojYRnIjSs86zNP1IBC/UdEdh
	 RLm5HSF/jU5mWbhjLL8AKGSmlifP7wf6JAWER78ObLZv840htTK8DzwHqiwfWMliA5
	 Yy+bNlJbQmifT3uZAIz1YMmRGa4EIrpEJsmCbN/nJicTWmjLJoo8cAtd2OhkV7CFfY
	 MIBmGv8bH3SEnoFDMqpLStgK1rdbavBbUa8qKom8tGQqsMeJe5XfBFI1xddgiJZBYb
	 7XBa6p2sE488fKgrotyVE77TIK52N4Lc9FfK2Wc5MqgfUl7WDDeIkzSpioIQuinN0g
	 c4JVCMh6wRdVw==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5198302d38so285727466b.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 23:26:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFzrQ0ZJk+w9jyYiMW7xdA+NImdjGQTitVX6GTX5N+iD1KvbP7kKydeKsnimJe1RFlt7jbB0N5//uyS+7s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1P9i2uzjcOPe1t9aL8lO4IfgJx/qHBv4E9pdBtYheHGV+znpP
	jjEDqDEy/zeKpZ0HvPNlOxaB9f9p+FrlPqF86AqRi0OUdipjVKyozzwy0K+pdPRBtnzkv13AfSW
	GqBi4RjwF8PjrtdOXVqrrf2jBjbFeFpg=
X-Received: by 2002:a17:906:c143:b0:c50:aa10:d898 with SMTP id
 a640c23a62f3a-c5262580a71mr285988766b.26.1796455586399; Fri, 04 Dec 2026
 23:26:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204074924.3927421-1-wangxuewen_ky@163.com>
In-Reply-To: <20261204074924.3927421-1-wangxuewen_ky@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 5 Dec 2026 16:26:13 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_CGFi-5bPk3kQnGinO8pqGy4pV=hJ6qJpiSaaqmPzzOQ@mail.gmail.com>
X-Gm-Features: Aa3M54rx6adn5E_42q_FwtY79HSPKVE9ZxW0mzXZP2k-o4U2QGKcUNE5L5xKjOc
Message-ID: <CAKYAXd_CGFi-5bPk3kQnGinO8pqGy4pV=hJ6qJpiSaaqmPzzOQ@mail.gmail.com>
Subject: Re: [PATCH v7 00/31] Report NTFS metadata errors and shutdown through FAN_FS_ERROR
To: Xuewen Wang <wangxuewen_ky@163.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Xuewen Wang <wangxuewen@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 4:49=E2=80=AFPM Xuewen Wang <wangxuewen_ky@163.com> =
wrote:
>
> From: Xuewen Wang <wangxuewen@kylinos.cn>
>
> Report NTFS metadata corruption, failed recovery and shutdown through
> FAN_FS_ERROR. File events identify the affected base file; volume events
> cover errors without a safe file reference. Preserve the volume error bit
> and errors=3D policy. Before SB_ACTIVE, metadata reporting helpers record
> the volume error state without queuing an event.
>
> Use -EFSCORRUPTED (-EUCLEAN) for confirmed corruption in the updated erro=
r
> paths, both in reports and in failing NTFS operations. Preserve genuine
> I/O, allocation and unsupported-format errors. Ordinary EOF and missing
> names or streams are not corruption. Partial-I/O and best-effort
> operations retain their return semantics; independent recovery failures
> can report a different errno from the initiating operation.
>
> Based on ntfs-next commit 660cb7022966 ("ntfs: map a read past the end
> of the runlist as a hole").
Please check Sashiko's review comments:
https://sashiko.dev/#/patchset/20261204074924.3927421-1-wangxuewen_ky%40163=
.com

Thanks.
