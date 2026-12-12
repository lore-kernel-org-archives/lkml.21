Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070184;
	b=YZX4YOVbCD2pcehfA7BvBjvDwqcw5Eq+ZD3DT67sSnjipymp+up9LV/MN2YXJ32/8H6Q
	 /o/wbGRvRu86Q8WD5uj/UK9Kwl4Fv9MOxIy44DpCGsQsWvZ4zQq14Tz/I5hjxNOU2LMXl
	 4IqPvRJvrMWgoeddP1b66m63zVRjyKQaStIBc96ncYqB1SDe0u4XGWHkFsitzo32v+iSx
	 orb8GuGCxMaNmULyBthPQ20Vl5b5hEPP++avJ57LmahRqYWxvME7MAtUbafrOST7ljDXc
	 amgcUefGSRH2fgF6X4D2MLqP/HI1VRQWu4s9j5KUYbDKV1lkanrD4ZmmTLJNM242hYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070184;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=47TFA86N3rVMiMx30+FDiu9WzFPs8oVWs6+Ah4f5S4s=;
	b=PzT7sl/7wGyEgO9bxh4fzcsmWft0ndfbCBSFViGqFIVe1RGec3w+UexZ9tMZtEveG7oy
	 t0EdgaPZT0e+LCCbWaGRd8eUGMkYKMnWOQo2OserIScIdRQALVl1RPvTLkYPwMwDwZlvG
	 SiNcsI4O+hdtB+uYdZk/DrVry9K598uBLRx3JK15t2ssSl/O5zBJFJ3sK/Q3q0Q4BlfO7
	 I8iVbeXApAcSPkDxgatbHnPzaOgxLS4Dfg0KbVhHQTH7ImOe8rulXhmi4DxCctxRrYWTQ
	 tnW9IdYlhLO7WzOwetxMioYWBQSpy9Zm+UhxmrBZa8jeJdFksmOuLOVIMPcQcLc+X6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lbPcd+Uy;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9A7606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lbPcd+Uy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=47
	TFA86N3rVMiMx30+FDiu9WzFPs8oVWs6+Ah4f5S4s=; b=lbPcd+UyMsRnlFgmKg
	I/jNk8NAkD+4VqfDSiwMqLChdnjkA5bfRUAdCDurYPKl3IPOppUSd61vm4HpfBlj
	9lxO0CQNqVX4B2BocnHyYrGlZ+9cE6kC0WiuQXOj92qsJpOpfvLWhT9YDLE9dZnL
	ugla7s7lhheTqGLnyOIllGN3o=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDn_yxaHR1re8N+PA--.54926S2;
	Sat, 12 Dec 2026 18:09:31 +0800 (CST)
From: shaos <shawnq1@163.com>
To: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
Cc: Shawn Shao <shawnq1@163.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] fat: zero the unwritten EOF tail once
Date: Sat, 12 Dec 2026 10:09:30 +0000
Message-Id: <20261212100930.2799395-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <87v74yvrf5.fsf@mail.parknet.co.jp>
References: <20261212063334.2374729-1-shawnq1@163.com> <87v74yvrf5.fsf@mail.parknet.co.jp>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDn_yxaHR1re8N+PA--.54926S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr4DXw1rCryxAw13Zw47Arb_yoW8Gr4rpF
	Z0gr9xKr48tw17XayDuF4UZFW5AFs3JFWYqr1kKry3AFykKFn2vF1Yy3yY9a18CrWFgFsI
	qr4qqas3uFWUAa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0Jj0byAUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Rt-jWsdHVvqIwAA3h

From: Shawn Shao <shawnq1@163.com>

I created a fresh FAT16 volume with Windows Server 2025 Datacenter Evaluation
using `Format-Volume` and ordinary Windows file APIs, without editing FAT
metadata or data sectors.

Windows deleted `OLD.TXT` from cluster 4 and reused cluster 4 for the 200-byte
`LEAK.TXT`. The 312 bytes after its EOF were all zero. A second file was
written with 512 bytes of `0xa5` and truncated to 200 bytes using
`FileStream.SetLength()`; its EOF slack was also all zero.

I mounted that same Windows-created image on Linux 7.4.0-rc6 at commit
`c7e6e95444f8ce006354c276220cbcf1948d086a` and ran the uid 1000 EOF-crossing
write and extension against both files. The
unpatched and patched kernels each returned 0/300 nonzero bytes from
`[212, 512)` for both files. QEMU snapshot runs preserved the source image
hash. A separate Linux-native write-and-truncate test also cleared the tail
before the trigger on both kernels.

The only positive result remains the mtools-generated image. I can no longer
attribute that result to a Linux FAT bug, so I am withdrawing the proposed
patch and report. Sorry for the noise.

The Windows creation script, read-only image inspection, and complete
unpatched/patched KVM logs are here:

https://gist.github.com/shaos26/312557b21afd56473b5fa6a020407d76

