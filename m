Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307783;
	b=kRhbWvEnEEZp66Q9pHEwCxzgeMXlC4daAQQR1xAvgLu1SITHk6K7THzcEfr9zy4fvLn1
	 m5so9Sy0PWI6slVk8wxhPN3p5jIbjSGb1b3GXYlCtvuXfTDAsayiY4kObwCWPWh/h0mg/
	 XdKPA1o2+tkosRrmPR6CXD4Lr3r5kvUGrqObkWxLfyPRxfLgnuH5oVbt4oNWtsxrYTGNg
	 w1bUBtfAqEDhT8KFoqa6LHSAO9umkS+vxMk2SU3BELN4479Rl6KSW90kitw/DioVQ2lNh
	 nk3RZqZmwgYakGe6Tw08VFI+xWY3+u6nSTuItbtLl+hWb5K5WPZ4UFIR/9GyR5Sws7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307783;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:Date:X-Mailer:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 X-MS-Reactions;
	bh=y7Qa13suC3i7liMoPRVlEabCIPMFbAG3t66wuFuL/Z0=;
	b=DA83ZvSfxdrmYir4f7+pHB9lKlKzEgM3PEGd7xC4lpj8E8I+Ip0TfDeGC1AZFd2UOWub
	 DAyVShMWSUmd0gjpuilshPDnBr3sNgxJ3CKvPudzMUenpZRf+bUozglXtpWZx0Ll7Lur0
	 QEIuurd6vWwLBfnsKqh/dLjOzC+vweJt5nwkr936JcnS5+lN0q44e6vWNDMR/54z8Ci4d
	 Qce3H+R/e/6BhrMH00BCDCjuwjH7L86kp4kVpMIClwLtND9q071oYomkFGLxok0YqJz2Q
	 zdw3Mx0ONfpVhfxA7kMrZ+K5QXB+ndQfl8E6OnV0hGMN1107tACCeUz9ZPDooB8h3sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=VU9yS9Xz;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=MVTr54kD;
	arc=none smtp.remote-ip=121.127.44.66
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A0D606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A0D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=VU9yS9Xz;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=MVTr54kD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Type: MIME-Version: References: In-Reply-To: Message-ID: Date:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=fe-13eddc7e57; t=1796307781;
 bh=y7Qa13suC3i7liMoPRVlEabCIPMFbAG3t66wuFuL/Z0=;
 b=VU9yS9XziOcQf9Q0nm2uuigJnJN376SqhnxzPKe65ssDNwX8J5QB+0EL5OexHU6rEK2Y9zojJ
 8pJZ+OoRMDQtVjCOI0MBvnBG7Oa3e8G4+ePJta1CejMbo7MYoWGgd+ieZn8UE8kHgPWgatyU0eH
 mCKrbEhHyGbsOAXJ/KsaQLg=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Type: MIME-Version: References: In-Reply-To: Message-ID: Date:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=default; t=1796307781; bh=y7Qa13suC3i7liMoPRVlEabCIPMFbAG3t66wuFuL/Z0=;
 b=MVTr54kDw2Avgh/gf/G3p3xwiDEWonvuP4GXtREnKXlWvCg591PCZaKFucs/Hw6Z9IzVNVYCY
 HtEJ2PMcxbKefRuGbZkNFsmsxxektYTvii6Bg7fElewrsNfE6PDX7I15zWhmKKxjKLQJ91nrqMw
 YxFAeQoadNIYi+6k4kkIJbU=
CFBL-Feedback-ID: 6b117b434da82926e24c583c:a397d8eb41068d273e4328207dc16f7c
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b117b434da82926e24c583c
X-Forward-Email-Sender: rfc822; echaudron@ovn.org, smtp.forwardemail.net,
 121.127.44.66
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Eelco Chaudron <echaudron@ovn.org>
To: Aaron Conole <aconole@redhat.com>
Cc: netdev@vger.kernel.org, dev@openvswitch.org, echaudro@redhat.com,
 linux-kernel@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Ilya Maximets <i.maximets@ovn.org>
Subject: Re: [ovs-dev] [PATCH net] MAINTAINERS: Update Eelco Chaudron's and
 Aaron Conole's email addresses.
Date: Thu, 03 Dec 2026 15:22:55 +0100
X-Mailer: MailMate (3.0r7038)
Message-ID: <E8BAB59E-FD3A-4392-AF10-D0E5C1E1E523@ovn.org>
In-Reply-To: <20261203135126.3842055-1-aconole@redhat.com>
References: <20261203135126.3842055-1-aconole@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-MS-Reactions: disallow



On 3 Dec 2026, at 14:51, Aaron Conole via dev wrote:

> We will use our ovn.org addresses for future review and discussion.
>
> Signed-off-by: Aaron Conole <aconole@redhat.com>

Reviewed-by:  Eelco Chaudron <echaudron@ovn.org>
