Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455244;
	b=zgG9U++1GhtoChz47jWQJZGur2u3ssPCC5IxluIZmX+nIfbMlAL0c5RIpx3bknICTmZt
	 vuVWEGmLRgVEnOeKKl2+fDYjLoNt+5y48KcazvN1GJ10UseOgk3LSlxAC1tpUTKC9GSrG
	 Qg6suOcwKOMyNZ801xPk1rGZhw5CiTYAKYZLAHBdWpPxbDT5YJGaeN9ClkO9lDa+SRD1O
	 yzTcwQUBLbA/Q8LOJIYf8hKuBi6RaLfQlxyswhYJZDKnmsNVntCvKB7tVyun77tOFNBUU
	 N6lfDk75UBoAy+lsRKFvRiLlO1q3Y0LOu4Coz7ltf3EgnBp5utEqAhz3+8bLQ+ZYYKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455244;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=F+6ZJSayUucWc0CiPkNfV5g+EOFAsLfdarsm9eO2b8E=;
	b=1gUvvZ7OKFm3XqyVxKd4Ajd7u02URqji3V/iVrdqz5cF0xoEB0BQ/IZJwqQubAceIZST
	 T9ZqzqlkdYsg6KAKv9ykLX7xAvlP969c0xoXCjhuUUYD6L/prU/3HrbGvI6H0PSWw4iB3
	 xaXgnAaS8AJwmzahecrhaX0jJ9MJtxUaJs9llTwJZCRqdp/xN99AAD/c2URoYTp04NqaL
	 7BtyhNIW1bpYPRuqKdmvloYEpn08wcBRyRifqORV0SV5+nWzZgTcjSQl8cM9vSbAMNXxB
	 qeiucUSy1SDUbz83/zK8fHX+czTvboMCcMLwNbssFpAH5SFowFoxE0Sr+X2gtqmFxoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvnYZlpx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C86606A339
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvnYZlpx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C3CE1F0156A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455244;
	bh=F+6ZJSayUucWc0CiPkNfV5g+EOFAsLfdarsm9eO2b8E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GvnYZlpxKL0N/blDQMfw8Qs/UwUO/GDk5Hqtqm6kmcl0EXB/gfwio0kPN8/q3f2Pl
	 UCLdoAGfp7xb/E3JnbiSnWExlbNh9FVPTZxDkLNvp52XgbntSIZOGK4nRZgAvybihn
	 mRqEOctFAeS+PLhozCLbXYVq5DXbkSHpj1cupjOkqzt4mKB5mENOr45XVI1wevLM/m
	 zKBvcRx0bJRoFSrho5Mno9KXbHwyMOweO6A+Yzv0Pd1x72dQMRL068s59gT1UHxzC3
	 Gds5p4lUUejXVmb+3VxvCgvyYvUo/s3LUkr0g2jhcTIL8WD3Vk9/ZBg6V7W6+zDFpg
	 G+i9Mx6Kykg3g==
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-50a5ee7e950so16761fac.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:07:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHNnNXL6SDbtH3KykaO6rQTJwO5Mm70l2WIFs4EKt7BQ+LKmUwR+/h13xVa2kjUh/kqDdv/x04CkhJvRhw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4Rm9Z9/ZYRH7e1GNDNuOBwhUUEZtcIA9xdE0Ws1+/EHKvA9FW
	XMZXvyxavz1jpEzApJ0zMszH/kLegjz6L1BjRL/u+Eo4PFbr3fNOpyuaRkdOJQknWN+txjfHQvp
	Q9z0sXX3mnVnstA9TznkcCiPZD93t/D8=
X-Received: by 2002:a05:6871:807:b0:4ba:3af1:7033 with SMTP id
 586e51a60fabf-508c64431ebmr3979050fac.42.1797455243381; Wed, 16 Dec 2026
 13:07:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-tsecr-reqsk-ack-v1-0-de83533e284d@hueske.digital> <20261214-tsecr-reqsk-ack-v1-2-de83533e284d@hueske.digital>
In-Reply-To: <20261214-tsecr-reqsk-ack-v1-2-de83533e284d@hueske.digital>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 22:07:12 +0100
X-Gmail-Original-Message-ID: <CAL4Wiip0DjNydVcnx1aF5H6Y-1sMWV--DW0kae1FqxG9ba5vtw@mail.gmail.com>
X-Gm-Features: Aa3M54o92i48VDVH8ws2WJkTy6w1Xyh0HeTkPtXbcXMEXvQjDKemmKP7AYoin3c
Message-ID: <CAL4Wiip0DjNydVcnx1aF5H6Y-1sMWV--DW0kae1FqxG9ba5vtw@mail.gmail.com>
Subject: Re: [PATCH net 2/2] selftests/net: packetdrill: add a TSecr test for
 ACKs of a request socket
To: tobias@hueske.digital
Cc: Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 14 d=C3=A9c. 2026 =C3=A0 19:45, Tobias Wiesing via B4 Relay
<devnull+tobias.hueske.digital@kernel.org> a =C3=A9crit :
>
> From: Tobias Wiesing <tobias@hueske.digital>
>
> A request socket held in SYN_RECV by TCP_DEFER_ACCEPT answers a
> keepalive probe with an ACK that carries a new TSval. Data that echoes
> it must complete the connection.
>
> Without the previous patch the data is dropped and accept() returns
> EAGAIN, for ipv4, ipv4-mapped-ipv6 and ipv6.
>
> Signed-off-by: Tobias Wiesing <tobias@hueske.digital>
> ---

Reviewed-by: Eric Dumazet <edumazet@kernel.org>
