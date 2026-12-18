Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797609921;
	b=kU24a6T6xLSlSjI1D/RiN1dHSMPiSCNCWxTA8X44MLGPMZewOsIElzHLNlahxtPbC6Y2
	 mstRNbZXlqe/BZBJDUytcETI+L1NajcilYUnA7ZF5N+qeLfEeJ5b+aA6eLaIgVOkwwmVw
	 AGw5uDTabxoKPQUi2rhgVQx+Vzw5WJnLpR21FUsssGUp7Y6GWIqgYsHGSh5tD1jrKMswZ
	 SgwW1IWCd9WcQROybW8UnJi9kCvq1hxBLM1kS2KzgxVxY3SqulhX5g/Cbgo+jPfmImwWP
	 o0vA/QR7dT2R0UsaWNuQIZmS2fd7tJQfg69VsEycyNp6sDCQkfwQqiAP+5KJjsg9GjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EPG2J60tNceRQ0AQUafXNCndMAjKsG7LX2Kg09/oDsg=;
	b=3kSfOBidTkDsPrsGVEPxIC5mP5Hx1bAtXK0lDlwlL6uWkJUtJUE/uRo4q9N2Ftzecssk
	 HDJqLrXzolosOoGUg4YRSRyajN+UISDa6LbYwj1Knma06cFSJ0sjRrsR18CRkClQ52g99
	 O1l0fOiQeWdePUY6RR+uuC9RfbXrua9hiBijUh4tHAtZnJas/LlRWZexzSjCFtdw4K8El
	 dOMxDup6hVIZw7p07alcqWgs5MJqdLsSZh9Izf5dtV1fHi2gS7wPnvgIkIYz1NYrdR6wm
	 Q3SMTWI+xUW342Dqv1T3+OVbamqmQGD+2OKBlPN/vWf72TppOqUSDI3MSUo/EfxRhQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lwhFAn6e;
	arc=fail smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9041606A683
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9041606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lwhFAn6e
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55df91cf1e0so11481cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:05:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797609920; cv=none;
        d=google.com; s=arc-20260327;
        b=I9hUZ0DocWYsHhbjzhf6qKzb/o7Pz0MfO2xfeet3CKCGvWb3FPOOJKXkL+97n7hp08
         u/GL7dIdxMrG1gfhMEV/FRHGT2rzJLF61M3jpEgkQx6uDt/DKL9lnTqLFOPnTzvMq1eP
         MrYXaunwT1bPjQQ4H2/z2CdCPZYXFat4uqOIAI/HfTxSPJF7dcd2CnEmvjUTBaPJ3ku8
         Chxb4KRVPqnC40QtbIGcTe0XssOSIQptGh+W92OxCwJgMDNsDTozRpmWK8/ZiGy5UFCs
         H6X5Nr26+3VLATVw3euAMMJw0yFFjoFoXxhAp+rGSG3iDL+UUV9ntOIo6oFnDCnooQ47
         HIJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EPG2J60tNceRQ0AQUafXNCndMAjKsG7LX2Kg09/oDsg=;
        fh=1DkRt0u0wnKIHcQZAi7wl6YruYlGJ2yLtl1nXiK7Uqk=;
        b=N/LfbvfomqzkPlKfT5ezch9jkkPUtW5TyWLn5GqRHWx6q9aaNb8mDe6KGx1xhqao1d
         T02k2iEU9K0DtrUgVYU0CISSRMHQSNlpaC5uzNBaxGmHqq54BMBfjAWhLAcApW30Jvri
         hVxYb1+z3jdNDxty7+sz7CvPopCo8zpRIE/uB25CxBSQHUUFxBp7vrJm1oMRRRTbGInR
         0nzM9OTYoxSoMNRPVCAs7UDpLUTf7GxwpZiTEbJbXn722b1AI6+UqQPM0peGINnUzYVv
         4HxyKZwZxYukcaXYeTi9hHTnF6iQ714Xh+XLlc8AngjKP51UcX6KCdlpt8tH6smvuyK/
         qk+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797609920; x=1798214720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EPG2J60tNceRQ0AQUafXNCndMAjKsG7LX2Kg09/oDsg=;
        b=lwhFAn6eLYnJSDseYbgBqs8rlRR8AK4HJHrpuUt0vSagyz8kliSzWxaoSzUVJXurjh
         ZDfYT0n93xPn/u8/OAxmxSc8fbxsp1uz3i1ypIUFhSKEw5H+dCN/IPiIM6lRCgVVTh1+
         pa6AfXM7JoqrPQa5CkNz9/icW2uVnAHUjY5VETP0whTruKzRra96x66UzsFk5HDS74S8
         PWIBy3dOLZvZSdhJLYHdgM6dBGtaMX3ZdKbylgYCmRjq9w1SIUxxiDv65Bbt+tE2gBgk
         ASYPwcc7XyQiPeHJ3y9Jwo8YoTODC5UVg3v9MmERgrcKSeqlUOu+eX/wrSDBQr2Y7m9m
         +OCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609920; x=1798214720;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPG2J60tNceRQ0AQUafXNCndMAjKsG7LX2Kg09/oDsg=;
        b=wuXh5/OBTTcb71w/tEULsD7eJ6vxhXpczXi5esnbQeyyLoAVmxulq9Bzyd1/6R1B2j
         nD7rVyGaWMHTn0nPlImuYFMVUZKG40zy6PPOT16EduXqo1sz4W85qUR2KCXRN/kDdst4
         qAL63EL+CK+M8OgI7S1BpOzm958D5AFH2+HcuV+FIve9IoVSj8FkOP2QeA0MhKM/exei
         jIdNwhDgyP+UoGtEgBqxNvNQCxF/sdmgBOFDzt4vq53zy/m7DJHmPq45k+oNRc/4NOMz
         bR+BjQigaY6CfqfBlqFSs0euNEyFTQNxtEd43klriO/Sb6WWJAfSaURwpcJSS1z3eMyD
         OPeQ==
X-Forwarded-Encrypted: i=1; AL+hErGmAtVUBdVESQrHy7azr9Eb8OybV8h7TMKszjU96DzUJBhYfNRXhqwFT3N5TS2ENNVCSOChIe7jC1Hcw6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZxFL9evQslmcZ/o/cZ3NLXzvAh/Q7WYPrLCDPiWgeS3upOQ/8
	QtXG/EHxAX7X1oA3ch9ApmrDBHCKz6mzC+cB1mim38x5pIUQV1Nr38O2T84VXjCC8LkSVqqz0iK
	/rbTa4udFn5yCXOfLz+qDhxtm14DC0IkaCdGOqTgZ
X-Gm-Gg: AZFdTZd5pZ62OyAiQOFDN5PwZh9DsMT9K+37RDSysI3kFaJlxQu0jisatvD8aag7wrK
	3JnZyjuBG4X95rbU+HGHlzFSdV9GMGMHyjJGErOUi2+T2NB98B+yGmhzfse9XnZqgWVgbSnaudp
	2yQbwpK3heeS9RB6SwqAycaqbDYm9js76IDyeQkBiZFUJ0xgfsbxXCcQIMPL+2b+eiTCjWtinio
	qoRk3HEA7uAbOSId5LOB/uiKuNFGIvNKFgXylF1esaeR4D7yYNDkUETO+K5m+31XdFcmZMthAjB
	knsiTumPbqlnAHON7VStHytGxSquKsYhnhR8LEiUwlCmQrXFW0YGM6s74MHDY04OOIkt796nxt3
	PThHh7nd9hKQLO9xzk6VucfloPDij6hYlb6jwu/cZmZ5kI7HeAjg+zkPvbci3tqSMktTJc31i/H
	7fZ9JiVTg/1uoWOG7PqmSnMTko5tg2Op2wM8tlZ8qbWXI07s52
X-Received: by 2002:a05:622a:5814:b0:55e:ac38:d3c with SMTP id
 d75a77b69052e-5605c383ee6mr9875831cf.29.1797609919065; Fri, 18 Dec 2026
 08:05:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214062028.1840087-1-xuanqiang.luo@linux.dev> <20261214062028.1840087-2-xuanqiang.luo@linux.dev>
In-Reply-To: <20261214062028.1840087-2-xuanqiang.luo@linux.dev>
From: Neal Cardwell <ncardwell@google.com>
Date: Fri, 18 Dec 2026 11:05:00 -0500
X-Gm-Features: Aa3M54oNRXnPHm5tUm94ozVBXlS6YvCSaiIOz3prH2YD3gc62du55kFesKTE_U8
Message-ID: <CADVnQy=Rbttcsp+XoQ_yDYCoE6pv+E3zkvCLQ9gHyGPH3=X_+Q@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] selftests: net: packetdrill: add test for
 post-FIN segments
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: netdev@vger.kernel.org, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Eric Dumazet <edumazet@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:21=E2=80=AFAM Xuanqiang Luo <xuanqiang.luo@linux.=
dev> wrote:
>
> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
>
> Add a packetdrill regression test covering post-FIN segment handling in
> TCP_CLOSE_WAIT, TCP_LAST_ACK, and TCP_CLOSING:
>
> - Overlapping segments with after(end_seq, tp->rcv_nxt), with or without
>   FIN, are ignored without advancing tp->rcv_nxt or SIOCINQ and without
>   sending an RST.
> - Pure retransmitted FINs (seq < tp->rcv_nxt && end_seq =3D=3D tp->rcv_nx=
t)
>   still trigger D-SACK and an immediate ACK.
> - TCP_FIN_WAIT2 with RCV_SHUTDOWN set still accepts an overlapping
>   retransmission carrying the peer's initial FIN.
>
> The test fails without the fix (the post-FIN segments advance tp->rcv_nxt
> and SIOCINQ) and passes with it via ksft_runner.sh across IPv4, IPv6,
> and IPv4-mapped IPv6.
>
> Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> ---
> Changes:
> v2:
>   - Send a second overlapping post-FIN segment in TCP_LAST_ACK so an
>     unfixed kernel advances SIOCINQ past the SOCK_DONE adjustment.
>     (Sashiko)
>   - Clarify the TCP_CLOSE_WAIT comment describing the second segment.
>     (Sashiko)
>
> v1: https://lore.kernel.org/all/20261208085242.826100-2-xuanqiang.luo@lin=
ux.dev/
>
>  .../net/packetdrill/tcp_rcv_post_fin.pkt      | 159 ++++++++++++++++++
>  1 file changed, 159 insertions(+)
>  create mode 100644 tools/testing/selftests/net/packetdrill/tcp_rcv_post_=
fin.pkt
>
> diff --git a/tools/testing/selftests/net/packetdrill/tcp_rcv_post_fin.pkt=
 b/tools/testing/selftests/net/packetdrill/tcp_rcv_post_fin.pkt
> new file mode 100644
> index 000000000000..1ab9cb426cef
> --- /dev/null
> +++ b/tools/testing/selftests/net/packetdrill/tcp_rcv_post_fin.pkt
> @@ -0,0 +1,159 @@
> +// SPDX-License-Identifier: GPL-2.0
> +//
> +// Verify that TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK ignore
> +// overlapping segments extending past tp->rcv_nxt (RFC 9293 section 3.1=
0.7.4),
> +// while pure retransmissions up to tp->rcv_nxt still trigger D-SACK and=
 an
> +// immediate ACK, and TCP_FIN_WAIT2 with RCV_SHUTDOWN still accepts an
> +// overlapping retransmission carrying the peer's initial FIN.
> +
> +`./defaults.sh`
> +
> +// ------------------------------------------------------------------
> +// Test 1: TCP_CLOSE_WAIT and TCP_LAST_ACK
> +// ------------------------------------------------------------------
> +   0 socket(..., SOCK_STREAM, IPPROTO_TCP) =3D 3
> +  +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) =3D 0
> +  +0 bind(3, ..., ...) =3D 0
> +  +0 listen(3, 1) =3D 0
> +
> +  +0 < S 0:0(0) win 32792 <mss 1000,sackOK,nop,nop>
> +  +0 > S. 0:0(0) ack 1 <...>
> ++.01 < . 1:1(0) ack 1 win 32792
> +  +0 accept(3, ..., ...) =3D 4
> +
> +// Peer sends 5 bytes + FIN; server enters TCP_CLOSE_WAIT with rcv_nxt =
=3D 7.
> +  +0 < F. 1:6(5) ack 1 win 32792
> +   * > . 1:1(0) ack 7
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE_WAIT, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [5]) =3D 0
> +
> +// Overlapping 1-byte payload + FIN (seq =3D rcv_nxt - 1, end_seq =3D rc=
v_nxt + 1)
> +// must be ignored: rcv_nxt and SIOCINQ must not advance. Follow up with=
 a
> +// second segment at seq =3D=3D 7 to exercise repeated post-FIN injectio=
n on an
> +// unfixed kernel (where the first segment advances rcv_nxt to 8) and th=
e
> +// seq >=3D rcv_nxt check on a fixed kernel.
> ++.01 < F. 6:7(1) ack 1 win 32792
> ++.01 < F. 7:8(1) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE_WAIT, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [5]) =3D 0
> +
> +// Overlapping multi-byte payload + FIN ending at rcv_nxt + 1 must be ig=
nored.
> ++.01 < F. 2:7(5) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE_WAIT, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [5]) =3D 0
> +
> +// Overlapping post-FIN payload without FIN must also be ignored (no RST=
).
> ++.01 < P. 6:8(2) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE_WAIT, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [5]) =3D 0
> +
> +// Pure retransmitted FIN (seq < rcv_nxt, end_seq =3D=3D rcv_nxt) must s=
till
> +// trigger D-SACK and an immediate ACK.
> ++.01 < F. 6:6(0) ack 1 win 32792
> +  +0 > . 1:1(0) ack 7 <nop,nop,sack 6:7>
> +  +0 ioctl(4, SIOCINQ, [5]) =3D 0
> +
> +// Drain the 5 bytes and verify clean EOF with SIOCINQ =3D=3D 0.
> +  +0 read(4, ..., 100) =3D 5
> +  +0 ioctl(4, SIOCINQ, [0]) =3D 0
> +  +0 read(4, ..., 100) =3D 0
> +  +0 ioctl(4, SIOCINQ, [0]) =3D 0
> +
> +// Transition to TCP_LAST_ACK and repeat post-FIN checks. After EOF
> +// (copied_seq =3D=3D rcv_nxt =3D=3D 7) with SOCK_DONE set, tcp_inq() su=
btracts 1
> +// when answ > 0, so a single 1-byte advance is masked; send two segment=
s so
> +// an unfixed kernel advances rcv_nxt to 9 and SIOCINQ becomes non-zero.
> +  +0 shutdown(4, SHUT_WR) =3D 0
> +  +0 > F. 1:1(0) ack 7
> +  +0 %{ assert tcpi_state =3D=3D TCP_LAST_ACK, tcpi_state }%
> +
> ++.01 < F. 6:7(1) ack 1 win 32792
> ++.01 < F. 7:8(1) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_LAST_ACK, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [0]) =3D 0
> +
> ++.01 < P. 6:8(2) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_LAST_ACK, tcpi_state }%
> +
> +// Pure retransmitted FIN in TCP_LAST_ACK still gets D-SACK and ACK.
> ++.01 < F. 6:6(0) ack 1 win 32792
> +  +0 > . 2:2(0) ack 7 <nop,nop,sack 6:7>
> +
> +// Final ACK completes TCP_LAST_ACK -> TCP_CLOSE.
> ++.01 < . 7:7(0) ack 2 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE, tcpi_state }%
> +  +0 close(4) =3D 0
> +  +0 close(3) =3D 0
> +
> +// ------------------------------------------------------------------
> +// Test 2: TCP_CLOSING (simultaneous close)
> +// ------------------------------------------------------------------
> +  +0 socket(..., SOCK_STREAM, IPPROTO_TCP) =3D 3
> +  +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) =3D 0
> +  +0 bind(3, ..., ...) =3D 0
> +  +0 listen(3, 1) =3D 0
> +
> +  +0 < S 0:0(0) win 32792 <mss 1000,sackOK,nop,nop>
> +  +0 > S. 0:0(0) ack 1 <...>
> ++.01 < . 1:1(0) ack 1 win 32792
> +  +0 accept(3, ..., ...) =3D 4
> +
> +  +0 shutdown(4, SHUT_WR) =3D 0
> +  +0 > F. 1:1(0) ack 1
> +  +0 %{ assert tcpi_state =3D=3D TCP_FIN_WAIT1, tcpi_state }%
> +
> +// Simultaneous FIN from peer transitions server to TCP_CLOSING (rcv_nxt=
 =3D 2).
> ++.01 < F. 1:1(0) ack 1 win 32792
> +  +0 > . 2:2(0) ack 2
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSING, tcpi_state }%
> +
> +// Overlapping post-FIN segments in TCP_CLOSING must be ignored.
> ++.01 < F. 1:2(1) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSING, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [0]) =3D 0
> +
> ++.01 < P. 1:3(2) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSING, tcpi_state }%
> +
> +// Pure retransmitted FIN in TCP_CLOSING still gets D-SACK and ACK.
> ++.01 < F. 1:1(0) ack 1 win 32792
> +  +0 > . 2:2(0) ack 2 <nop,nop,sack 1:2>
> +
> +// Final ACK transitions TCP_CLOSING -> TCP_TIME_WAIT (socket closes).
> ++.01 < . 2:2(0) ack 2 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE, tcpi_state }%
> +  +0 close(4) =3D 0
> +  +0 close(3) =3D 0
> +
> +// ------------------------------------------------------------------
> +// Test 3: TCP_FIN_WAIT2 with RCV_SHUTDOWN still accepts overlapping
> +// retransmission carrying the peer's initial FIN.
> +// ------------------------------------------------------------------
> +  +0 socket(..., SOCK_STREAM, IPPROTO_TCP) =3D 3
> +  +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) =3D 0
> +  +0 bind(3, ..., ...) =3D 0
> +  +0 listen(3, 1) =3D 0
> +
> +  +0 < S 0:0(0) win 32792 <mss 1000,sackOK,nop,nop>
> +  +0 > S. 0:0(0) ack 1 <...>
> ++.01 < . 1:1(0) ack 1 win 32792
> +  +0 accept(3, ..., ...) =3D 4
> +
> +  +0 < P. 1:11(10) ack 1 win 32792
> +   * > . 1:1(0) ack 11
> +  +0 read(4, ..., 100) =3D 10
> +
> +  +0 shutdown(4, SHUT_RDWR) =3D 0
> +  +0 > F. 1:1(0) ack 11
> +  +0 %{ assert tcpi_state =3D=3D TCP_FIN_WAIT1, tcpi_state }%
> +
> ++.01 < . 11:11(0) ack 2 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_FIN_WAIT2, tcpi_state }%
> +
> +// Retransmitted last byte + initial FIN (end_seq - fin =3D=3D rcv_nxt) =
must be
> +// accepted without RST and move to TIME_WAIT.
> ++.01 < F. 10:11(1) ack 2 win 32792
> +  +0 > . 2:2(0) ack 12 <nop,nop,sack 10:11>
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE, tcpi_state }%
> +  +0 close(4) =3D 0
> +  +0 close(3) =3D 0
> --
> 2.43.0

Reviewed-by: Neal Cardwell <ncardwell@google.com>

Also looks good to the LLM I asked to review.

Thanks!
neal
