Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242098;
	b=mOrS9tNrxdalUCMt6xBHK0bNk69MxWlKoN8eOFEPNZdRQQO7vKAfFE2b0uQa3a99Bd5b
	 BXex0Rq6y787vS/909NmgXsf1x1KMShk5Kfl2ahmp+jkjOCv8nNiwZvTIrRID0l1wtV+q
	 rnKy3zc2TTUHcXm/NMVZGhmxdo0AhENDB8b2NBvfasYwAM84nn2nIoTmNAB1iGXWvcF5L
	 zlMqBirt6gUSByEeEj8C/LviFok924+7Wgl1A40TK1Qqi4Sf5IunW/zNXmGP7FSoA3WbD
	 RT0h6Su4anZLlbk+Ip0exbq/3MUg9XEaMwLB9H1BR0jkQSwwY6o6ibPfoqqndkNr/JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242098;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WGUVdW3W+W8s+FA0Ae5V5OCsumPN+wvHv02zCPRHiMk=;
	b=5qv3+RY2IyyWmiKsM2aeAR+t793oa95xFmhAydKI1MwvzxSQuYs9lGmPI/E0aHekoZeV
	 4pnNWNwvLNf2YkmiQqRKVLrWVINEGgzVXpkLjX5YELgAlusD89Rz4WwRapEuBFqDq/DNw
	 ZcRwUkNzPKw/ItgeWRI/toDi0O8IYUsAYf+fIuyXVW+I43NhV9/t15JhsfkUiJT65s8vB
	 4w8vhWLz/fPBZ4pDYIPVTQu3KLVxsCkwk8H8iDlOy4Xx0UyOYtEcZwu3nT2ArwFOsORno
	 kK296Oj/tqD5k3ZSs/Qf2f4TH6/o/YAjDadL2UcKh+bR0jgZcOFDIvXE+0Gyc7YXvTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=bR+1CsdO;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD82606A33F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD82606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=bR+1CsdO
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id BB81B40E024F;
	Wed,  2 Dec 2026 20:08:07 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id YNR1doHuRoER; Wed,  2 Dec 2026 20:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796242084; bh=WGUVdW3W+W8s+FA0Ae5V5OCsumPN+wvHv02zCPRHiMk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bR+1CsdOe19TKZU8Fv6zyO9G5s9/czGzuJTQtrBKkIhUOiITT729n9Sl+NjZnSl8Q
	 lM78aw3pHtt4WWEaRl/vlFLlIno1t1Io7MrtD2Rq5xmyOhwO0WS8lgWuBH2GTqDeij
	 lWpfIRCYzeWwllCeHSRjiiHzEhXAh7sjx/YOioZcUw/Sx10nN0v2cpEK1dpnSYjYrv
	 XWOx+RnkfSSIY4eCotDq8UMLz84BrUrK+aJk60cMcgUWOl3s5nKAm46zGB4mMF4GCf
	 0LeDglLFm4+KMgqjdemvuCczhQH5QSat44+IpX/2sB9fNpQd55Fq+zCtasDGLez3QE
	 2K+QFs7Dv+aLjGUJ9rYUOVJ+cc/tBqvR4imzvXm1s6NtkC1le4ENyewqyXgJmm8RHr
	 iYtyiRW+xGx1O0gDcD6RIl8h+AtqhrhVpvEdPDLhrD1KL+zITOvhAq0ckRV3Se9p43
	 4DSc1CWgRJ3qvQPIZACz2bgECKQHJ9dleNenCktgyYirVd62IpUS8iNOBJ7HFVeZkl
	 SuB1MB/z+RY1h1LXKcmVWrsrVzsTJl54cO67ncHW1SBf/DTsa3+8sM3eI9ubip4DO0
	 olaj2GOX3B7pOqlmlS7j1641oFHkz4PX2L1sEoSH6qtnz8pJhLH04PqiXBbsNMa65B
	 S3/xa9dIYJb2/jQn8CkizuBw=
Received: by mail.alien8.de (SuperMail on ZX Spectrum 128k, from userid 1005)
	id 624C040E0252; Wed,  2 Dec 2026 20:08:04 +0000 (UTC)
Date: Wed, 2 Dec 2026 20:08:04 +0000
From: Borislav Petkov <bp@alien8.de>
To: Ilan Bonneau-Zamon <yolezz.secret@gmail.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9] x86/amd_node: Continue initialization even if SMN
 reservation fails
Message-ID: <20261202200804.GAaxB6pMx3bA8mxSZW@fat_crate.local>
References: <20261130185948.GEaw3HpPbI3DhI6BRx@fat_crate.local>
 <20261201120634.5191-1-ilan.bonneauzamon@gmail.com>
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
In-Reply-To: <20261201120634.5191-1-ilan.bonneauzamon@gmail.com>

On Tue, Dec 01, 2026 at 01:06:34PM +0100, Ilan Bonneau-Zamon wrote:
> I haven't hit this issue on a specific machine; I noticed while reading
> amd_smn_init() that a single root failing pci_request_region() wasn't
> handled gracefully and would abort initialization for all remaining
> roots. I wanted to propose a patch to handle that edge case properly
> before it ever becomes an issue in practice.

Well, the question is simple: can that happen? If it does, do we support
a half-setup system or do we fix the issue at hand so that amd_node
always works?

It all boils down to does it make sense to do what we wanna do and is it worth
the effort to support it?
