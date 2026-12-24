Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122018;
	b=Iy8jkK4qgP0wAbeiIiMLrndoQYkepPsQIX7SZeZ/0omjgGtUaeLIX0VX3fCqocMXVWSj
	 +yP798BFpwtmrcZfhpOJ6H3mI5r+0YDg9VJh6UJkGUSgiPq5FUSEo9PL83TSF6r83u4kt
	 Z6UXhsLMbxRGTF7eWxfY9qlMBkR9j8NO4vvH74R1xbaPQrbBpeHEI3xg7SsdQVqNTghJL
	 k/oCBavXhjYsFrjVKF4IvPhJNHJHJJuaIKfoY9W/Apa4b/MwjOiV/5gnMyxyVo2znHbuu
	 /6/zAGOcpF8eBvnbD+oCjTLbiBVl68AY89JJkOoLjscGH9DivPGJarJDGl1LYslO0/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122018;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=NDWX1PKKY4Vz07QPLPhZKdYozyVoGpwSY0vMC6Uzmz8=;
	b=MUrXavGdHaSxP9GrY4hP+Xfe2O6M0RCKAATDj5PwDaYVBz2GV9Mvd2uNEebyBwlDYIIQ
	 zIolodbDPIbZpd1Hqm9fswb/QHae400mK8FQrosVP9iCNkg7TN5khzH94ujaN4MGPwA07
	 N1sp9nYmX2EGsbi44YEziZgr+LNfhiP94F8Z6PNv6w+nKVcIxYllU5ytli9A4yH1ODl1s
	 H4F8MfyRObr+EjqZaDtab4/iEdODnHq1JnACSvAiblUbP1xAGFWEaR359wEHO6Q4Gd8Sk
	 ID6/LWoCqMN9RI5muvQkz77vX/QTv9xLxskh6Hzu3+dBFrqN2hCQqraSWlFvc9fKUOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lWQ28jsg;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1102F606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1102F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lWQ28jsg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 10DD71A1BDF;
	Thu, 24 Dec 2026 14:20:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CCE91604ED;
	Thu, 24 Dec 2026 14:20:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B5052102F1ED1;
	Thu, 24 Dec 2026 15:20:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798122014; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NDWX1PKKY4Vz07QPLPhZKdYozyVoGpwSY0vMC6Uzmz8=;
	b=lWQ28jsg7NrZYOtyGblI8UzDnJhcR9FWSi4wonWRCI8sKeqJXOk368zVYzFexdak14uXGn
	KCF8eEsJIjoLC+YNBFCb7CbihC13MVBim4j1DskRfPh21gTpfpYnhwqjA6caeH3lgVGd4X
	WoSGkVi46LloZHuVmACuWBwKruCehaD46OOdGCl/1iGuSHpdLWZ8xWK2vQphmhtHPzTZeT
	EQ/mfYimCHMsKTd36Q8DJtkmoDvyg59EJEUqr+FOX/5rjTzNV82dS3r+rf5gKT+Anlczbp
	eVoYciiM1XuNJiM07Kpn0fmVW5SNWRVCuBhvyOo8aK1V4AbXOM7ytK0dvY9RLQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>,  Brian Masney <bmasney+clk@redhat.com>,
  Jerome Brunet <jbrunet+clk@baylibre.com>,  James Hogan
 <jhogan@kernel.org>,  Mike Turquette <mturquette@linaro.org>,  Michael
 Turquette <mturquette@baylibre.com>,  Krzysztof Kozlowski
 <krzk@kernel.org>,  Marek Szyprowski <m.szyprowski@samsung.com>,  Ulf
 Hansson <ulfh@kernel.org>,  Sergio Paracuellos
 <sergio.paracuellos@gmail.com>,  Heiko Stuebner <heiko@sntech.de>,  Neil
 Armstrong <neil.armstrong@linaro.org>,  Kevin Hilman
 <khilman@baylibre.com>,  Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>,  Jonathan Corbet <corbet@lwn.net>,
  Shuah Khan <skhan@linuxfoundation.org>,  Randy Dunlap
 <rdunlap@infradead.org>,  Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
  linux-clk@vger.kernel.org,  linux-kernel@vger.kernel.org,  Stephen Boyd
 <sboyd@codeaurora.org>,  linux-arm-kernel@lists.infradead.org,
  linux-rockchip@lists.infradead.org,  linux-amlogic@lists.infradead.org,
  linux-doc@vger.kernel.org
Subject: Re: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
	(Jerome Brunet's message of "Fri, 18 Dec 2026 20:05:09 +0100")
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
	<20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 15:20:10 +0100
Message-ID: <875wwi4v6t.fsf@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 18/12/2026 at 20:05:09 +01, Jerome Brunet <jbrunet@baylibre.com> wrote:

> clk_change_rate() has its own copy of the parent switch sequence of
> __clk_set_parent(). This copy has no error handling. If the hardware
> refuses the switch, the framework continues as if the clock has the new
> parent.
>
> Use __clk_set_parent() in clk_change_rate(). When the clock has
> set_rate_and_parent(), __clk_set_parent() can now program the rate
> together with the parent.
>
> If the hardware refuses the switch, the clock tree now keeps the old
> parent, as the hardware does. clk_change_rate() still does not report
> the error.
>
> Fixes: 3fa2252b7a78 ("clk: Add set_rate_and_parent() op")
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>

I don't know if you intend to prevent these fixes to be backported or
not? If that's the case I would recommend to explicitly tell it with a
 Cc: stable-no-autosel tag (I don't remember the exact line for
 that). If you however do intend to see them backported, an explicit tag
 might be relevant.

Cheers,
Miqu=C3=A8l
