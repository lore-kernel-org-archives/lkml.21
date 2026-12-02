Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202027;
	b=IJJsXyO7ACnpGkmfpiFwa4xvvijkmMBHpFmISQG7Nf5EaVYw/5OhpTLbZrO0YTL6MvPk
	 Yo7okshoXbjrZyS0dEDSAiubEUkP/dd1TSX9mVvg4/WjO653Q+nouP+xxsiv7hV7G+Ur8
	 xX7DplqxrPgFYiWRDyRq2Ufw47aVZl8y1jUw8ktlv7mTHJ+BXCNBEIaRyDWFQ49iDovNj
	 ucwys/GjskPZjOe7qgCrNPN5XrPSlf7L6aQr3ydhXuBTzG+knhipxXuKuIs17XNqv1YKW
	 sEUKd2d6hbpsjcIOmZdeLM3HTGjOD1wAj7YvarC/Gu9+c1cHcdifd5ReW+eOkPpEyJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202027;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=3zIbGwaOaK23CG5QIpwCQWIrAdJ9X9uU3uBU1YemaOs=;
	b=L9rXUbmRTprMJJ5J80uFZIo14rPVBICMEagpLms9zgwMT9XBgMpHJ5MvgWbQHyKJlkrv
	 M/BF+C3SKrY12GCj9o4WWceW2q5mhf+EV2jes07km3zDf0eTVa9XhAgOoL54F82fRmCJ4
	 GrYn8TyfD5NrherOOJEn+P+4mo1FFjPLiIF6vP9VEycdDRthEcbXTzuYPdVm3c00Mv1zD
	 iHgbQEeCIqgGgbxk/ZdIo5Cx65tslWwfFTYQ3cBfKz/tM4jJca+8AhCIGZzBLTMv0m6ra
	 hewqvsrkeLe6PiD8w2ErKyp+N6EW5rJ/fxqnPZYfomTWHVF25TwBZ1POpdz5QGKUQ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=ORS6mmt4;
	arc=none smtp.remote-ip=95.215.58.183
Received: from mta1.migadu.com (out-183.mta1.migadu.com [95.215.58.183])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E91606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90E91606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=ORS6mmt4
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=luBnfgNC4tEU6B1n3SmMw6piBybNM0BH9CmsvPN6GbE=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796202024; v=1; x=1796806824;
 b=ORS6mmt4YXj9G2tQI9txXS3Z1uzbU4uooUjwnaS3Gkfeik6NxQOxehpplhOR5PpOF4AJ+xWY
 Napp0L/sFY0EarCNNgKs9r3+SzKrZooeaRIqe1TAMs2ELF+sjf9Qjvhra5Aqnc1LvX2IAj7JLZB
 b7CcXES/fuYFNhq7m6/WNKPs3tzYseWzohu1a13C//HCh8BcFMMiWzoMDL/LQvdNP7tB+qyvxO/
 XiG5yNjCx+EEEVWYqWjHKxlSCXSdc623+TV6ocwXrBjW1aku6jKHITVmbXN/5PosK/VqAIBNjs6
 rOX4OPZQ7JuVGGtLQib218gD4zuWobYSzQ09+SqzHbBzQ==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2d4ad2ec5f05f9f5;
	Wed, 02 Dec 2026 09:00:22 +0000
X-Mizu-Trace-ID: 2d4ad2ec5f05f9f5
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 17:00:19 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 14/25] docs/zh_TW: process: sync
 kernel-enforcement-statement.rst with the English original
Message-ID: <aw_eIyTe4RqiRSbE@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-15-chenyou910331@gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261123110217.170025-15-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:02:05PM +0800, Chen-Yu Yeh wrote:
> The translation carries no "update to commit" marker.  A comparison
> against the current English text shows the content is complete: the
> signer list matches all 109 names, including the later additions such as
> Arnaldo Carvalho de Melo, Kees Cook and Luis R. Rodriguez.  But the file
> still begins its label line with the byte order mark that
> commit 9e255e2b9afe ("Documentation: drop optional BOMs") removed from
> the original, and the prose was converted from zh_CN:
> 
> - drop the byte order mark, as in the original
> - retranslate sentences whose meaning had drifted: the additional
>   permissions apply "with respect to any non-defensive assertion of
>   rights under the license" (rendered as "as any non-defensive
>   assertion"), and the uncertainty to eliminate is "about our
>   expectations regarding compliance or enforcement" (rendered as our
>   own uncertainty about regulatory compliance)
> - rewrite the two quoted GPL-3.0 provisions so that the conditions
>   read in order, without the duplicated "reinstated permanently" in
>   (b), and use 版權持有人 for "copyright holder" throughout
> - localize terminology (內核→核心, 社區→社群, 用戶→使用者, 項目→專案,
>   分發→散布, 爲→為), and translate "Except where noted below" as
>   such instead of "except as mentioned below"
> - wrap the :Original: line to stay within 80 columns and drop the
>   blank line at the end of the file
> 
> update to commit 9e255e2b9afe ("Documentation: drop optional BOMs")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

The same.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
>  .../process/kernel-enforcement-statement.rst  | 59 ++++++++++---------
>  1 file changed, 31 insertions(+), 28 deletions(-)
