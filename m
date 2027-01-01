Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823714;
	b=hdlZZCtWNTO8AXKuHSpVrD6qYYzjZZPyJ/ufA+EAS6uljFlhApDqi82yUVBOCbzFqKut
	 6DS+5EGn3UWp2r5tXqbxT8vZ2QiSwUGSSToqpUlYQNIVWpbQRoiWmV8rdpG2+jqy7mR4a
	 akak58Iq8PP+dcRb50xZI1I9g9ea24LumyABKZM19ImRwr0IT2tR/95bcEFIUCy+CLAUT
	 UM47Xvrjv9gki13zVjxuI6lVaV+Hynx6qFxAxvtwFPoDhuD4FZsyrk57JOiV72I58nPHs
	 vjB9aiihIl0WJGbsggvGjL4ZVBkkQ+M3i5gvcEWuH2xPWEEgBjtkLlbub1m9XiTZOnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823714;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=xfu/0r7f4YccQyXXE5s5ByQUHaG5vklHHpddrtD4G98=;
	b=Wrwow5APbmYTEwuTMdNoma9yfTmD73yKj/TW+G3JRevl0qE54VTzSlmAg5xxy+eO5mjg
	 c1qdoEv2S3jkXF/eWOFqoSJnkcJCCpkNy3kZWqW3J1iGuHxEFsBn1fwylGWiIid7odNJG
	 ans9le+xOcGzEixOqRyXBWfPI/cmLj/LGPtHTK8/YYxY2OODvtfYeZHlLm4WYnbqT/83x
	 FE3ASK+Ppn8H2JFgv6IXm0l0Xu7pwC5tCXfQGf7yeApj9KeECtBbyrcxSQg36+IMAlaDS
	 1fJdl4CQ6V+tGcfG0l69qoWSJEdaTESyNTbWPZxSlR03gb2iQ3/VUiKFMzBXSb7A91g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b="TSO+zi/g";
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E336606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 17:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E336606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=TSO+zi/g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798823709; x=1799082909;
	bh=xfu/0r7f4YccQyXXE5s5ByQUHaG5vklHHpddrtD4G98=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=TSO+zi/gY1hVkglMTjL+B+XgwbOPAReqRcQeE5ZVnBGSQNy+VbT2G0PchuO95+erp
	 Gi2hCeQuCZKgsg+woqB8Pf0pcrLyE/zbPg03PVtWpjE/lpALKQqlcI7ah6+swcfHJQ
	 cxwpVwuBOhQ/Wv6xFVMQ5480gOcxvCH1djEKiadZZkvEp6Ji3aR49bue5PAHk7dbng
	 vU2Xh9iuK5Uz2GWt/bP82W9DzavqZK199VEIO9Hc53NxPx4f6NyP8qJw2lLfxGs91u
	 4DMC1VUc8FEAsYNzKYHiemI/JDq761RanCcLDwmkiv/P/h7QELebE8gGUc3WuadoJb
	 TGjb6rKkbcUTQ==
Date: Fri, 01 Jan 2027 17:15:05 +0000
To: Paul Menzel <pmenzel@molgen.mpg.de>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, Li Nan <magiclinan@didiglobal.com>, Ni Xiao <nixiao@fygo.io>, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] md: check for a reshape before a resync
Message-ID: <RYR3cNuyV15Vye5dBF22NFJZm7keC2pCVcOhgThwahNtG0pemlEuj-BVD1LAbfNYaNr1UUT3ITuu0UIRpykl_yCZ3zVJb43p1lITpfCJXLE=@raidlab.org>
In-Reply-To: <273ecaef-3ba5-4757-95aa-6779b8d91ef2@molgen.mpg.de>
References: <20261228041134.2734962-1-mc@raidlab.org> <273ecaef-3ba5-4757-95aa-6779b8d91ef2@molgen.mpg.de>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: d383ae7c30830588716802f0269db3fc536450b7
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

Hi Paul,

thank you for testing, and for checking the older versions as well. If I
send a v2, I'll add your two observations to the commit message.

Miroslav
