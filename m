Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641699;
	b=Fau6NzvJrTxyw1RwDbo9BhjsTKhuLrdXxfYflA9Qdi8xFSm+nUz8Pgn8Lb19gg4l+gPm
	 DIB9dGWnpmJKD742WMTbbU4X7wsmI1Mqd8uppTuAUEuaUrIuqygA53UEw4lTB9jZ3d+rh
	 6TrLMnfVG2IOBUADZLQkYOZAr0hcwezckWb5aiP+EixjCsjp32CxYXlRSbaRrzh/cH8Q6
	 S23Gh9YFkc7agZFvi3UsAZ13D9A9g8yFCx1q9ZMUE3+bP6m82d7dXiwZpqmrUuWBHKKSH
	 7p7duUlBGDG2MlWtal6DLEszDNDTs2ny/KBf1IaCvskc7DfuJzcXvx3nMxo9EG8rG3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641699;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Mutt-Fcc;
	bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
	b=bz7uscKGbYXxzqL9hIV0BNqeHdp0lqzZLBep91kBCtWPgUkhYRivIEYBwrU9CfQnzHBp
	 rAgmY7OX39jZx92DYRpndLQcoUC/QEy4CrFTnCfWV/m5COLQOuilumKyeffZBXOGJVDXx
	 e+TbAzX4EAolQd/ZP8CV7D2lkNhvsK0UPNxWh4beJ1TdsHaUTCrGJVfPUXCj37Pc+qoTo
	 b1s6flgTs9qZC6rn8OiA6U3La7nuHfK1TYreNHjIdEcjpuYr9dzit67VKAXI24CwVgqOE
	 YjMwvRAhEb2CG5dzQ5kB1LguaDJEAMwKAF+nygyDW6tUXVUlyjpEGB0sBA7a6iOtE5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XZrIpUVE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="nTTT+Wu/";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC4B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XZrIpUVE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nTTT+Wu/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798641698;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
	b=XZrIpUVEhq+U9l98onNrR6V55ydA0ncTGSRbH+pPPFTmJbaEzD35gnlKT+swfwqyesp6ei
	dtAvX9NLinfGBIIwpToyeaIpMl2qvBH2SANEBzgXIMMTLwSRigfJJTnKfImgkKoLSYfTJF
	TUg8OMVgtSY6SRX2zyzPjPPrT2SlJrg=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-583-1_2wsqJsOgK5QC1A9tW1Wg-1; Wed, 30 Dec 2026 14:41:36 +0000
X-MC-Unique: 1_2wsqJsOgK5QC1A9tW1Wg-1
X-Mimecast-MFC-AGG-ID: 1_2wsqJsOgK5QC1A9tW1Wg_1798641695
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4eff2e378c6so4542406f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798641695; x=1799246495; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
        b=nTTT+Wu/DkE/3XdPdI2JGa4na5n+o/l9f6jm5ZuNYOj3bN1J8xt5wyFhz4pguNYpYM
         Lx8R71Nj1NJNA4Je6pRlOmTwOomb1tL+G69uVP7ndSXRe3gSp5yvNAChUyZcIolFXgLJ
         t8atPKDxf5n32Oh0Be/0HdbvLatmKWgCtGrJhbIMk8hNtdBzobSSe4zL1TGk1HNjaCHb
         kVy8nonZi1nh/1zIDEppXluAlN0tMtir68HX7jf4trgiS+wVqtxspLWNtfqaDvnFd/cE
         6Npnqv9k9BLuhdwSD7Bt63RgMzsfgNFmHZnk4uDAvugXo7DHhIxAt1ir4Q4tWv8LWBzV
         5EZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641695; x=1799246495;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
        b=wZi8p6vM8cO+aDtqcs4u+84rP0Otc/TegVM4dCr8+j7r4e91WiOPtf0GWZwFOAH+nh
         tc4uLr8ppmR0Od3p5YzVTG/udwHM1b1EsRcx8yGeGSfvMSHb6ECidAU62QeimIPtg9kN
         4VHECH8oAkvewgDXkJS31uz1e0QVjY/5OqGt0gyICXqBjG/sMSMsxhb5p3TCefgf+kC4
         cMcuIFKV/h/noruKTkMT7YmtM7PO35LXvX33KijTqMT5ErbpzD0fdw1is/HafiM85T6H
         hiJhmv2ZMrX4hdTPtgoGnm12h3xlGF33gnNEpfyOjOJ1YSDxbybgPofpJTZby7LnteDU
         gTxg==
X-Forwarded-Encrypted: i=1; AL+hErESa6xCmzJyf0bHoXoVoGHZLJv8igGPwATAjteLhGfGBb7fjOkHlJn4KtC06evy46JvBntaWTrAuAk+fYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ8aMXx23Q4IiB6BGUjeuxvjspkBHNbc1tZwPruxnxsDW900S/
	gufuHeGnEMyTmcdwEwCzY3LwCo7WgG2xDkR+0oHz3CQPshmcgPVzL2ZJEYRays6u4CPz8MHILNa
	cDuyfrIrr0ygAavDNLNFs/Jp/ZopOPrzpL0ebhgbeaz9uD2Xa45a1MmwF4Y5jtNjWIQ==
X-Gm-Gg: AZFdTZdk1LgK/dstxPaXeI9P/wHSSbHfcogPBMcp1aXT3XVxBLxP3NjuHZoBzO9wRcl
	N3PPx8Fd0fCXZ+CV+VVxI+Nx/IQripw2GxD144zLPTTWwfWm3DwjzGhTRAYswZS9OKLfmCBMfUa
	GNLMg2NZ96BuUAPttx/AlnPiM4xxXEhrY2NaH3SGmqnfRAP3BWyS2JCKJgHLuyELyRLfXzL5bkb
	kIHNm6eAwBffafscPouoY9cJsZUU9eMm0p/ZDKRgoVtGGWq11DW+X0A3pJTssyRxC8YB6fRJCMk
	MmGlzafrFe9p7guYa2dThOMR80PFYw6L9i6tt87SRlnANdPZo0IfUO6kJ1wXq+LQJ70SMRTYJeO
	hq5jK7JtCVSwCIPFVtA7UvIPghlFfC27+EyeS6xlF5P/s5/am4CXe
X-Received: by 2002:a05:6000:200f:b0:4ec:a5aa:87f2 with SMTP id ffacd0b85a97d-4f14f74de26mr32723631f8f.17.1798641694847;
        Wed, 30 Dec 2026 06:41:34 -0800 (PST)
X-Received: by 2002:a05:6000:200f:b0:4ec:a5aa:87f2 with SMTP id ffacd0b85a97d-4f14f74de26mr32723585f8f.17.1798641694248;
        Wed, 30 Dec 2026 06:41:34 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm50185853f8f.32.2026.12.30.06.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:41:33 -0800 (PST)
Date: Wed, 30 Dec 2026 09:41:31 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, mst@redhat.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: [GIT PULL] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230094131-mutt-send-email-mst@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mutt-Fcc: =sent

The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 0951f79f835e75d03762da1576904f139428b098:

  virtio_blk: validate zone append sector from device (2026-12-28 05:27:12 -0500)

----------------------------------------------------------------
vhost,virtio: fixes, memcg accounting

We now correctly account the vhost kernel memory allocations to memcg,
which is the right thing to do, but of course there's always a
small risk of some misconfigured userspace somewhere breaking.

Besides, just a bunch of small fixes all over the place.  Nothing stands
out much.

Testing a bunch more.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Guikun Yang (1):
      vhost/net: initialize the whole negotiated RX vnet header

Hyokyung Kim (1):
      virtio_blk: validate zone append sector from device

Jia Jia (1):
      virtio: console: fix use-after-free after failed restore

Peng Hao (2):
      vhost-net: free the zerocopy ubufs reference when a vq is reset
      vhost-net: return the descriptors of a failed TX batch

Stjepan Poljak (1):
      virtio: Remove debugfs entries when device_add() fails

Tao Cui (1):
      vhost: account the per-device kernel allocations to memcg

Yehyeong Lee (1):
      iommu/virtio: bound the probe-property walk to the probe buffer

Yuho Choi (1):
      vhost-scsi: do not validate vrings during endpoint teardown

 drivers/block/virtio_blk.c    | 65 +++++++++++++++++++++++++++++++++----------
 drivers/char/virtio_console.c | 50 +++++++++++++++++++++++++++------
 drivers/iommu/virtio-iommu.c  | 13 +++++----
 drivers/vhost/net.c           | 35 +++++++++++++++++------
 drivers/vhost/scsi.c          | 32 ++++++++++-----------
 drivers/vhost/vdpa.c          | 14 ++++++----
 drivers/virtio/virtio.c       |  5 ++--
 7 files changed, 151 insertions(+), 63 deletions(-)
