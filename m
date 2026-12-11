Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965198;
	b=eoXQx2D/wiYsAZCnsrF01Mi8Ea4lVSfnAWIQqiaZILp9rmcFinLTTLWcuY7Y8LRbp4PK
	 4VTaVHcv9DyJxfsG4dTmAxj2FDPr/OT8FAlyzhXksPxwqrgwo+JrvXttaKGOzUPBNT4Wo
	 Oc/UApl50+uRMhLIUm62DtnRBsxx+9HPqwQ8oWSnAWc9D9mEPAiHp4vcFSoZEgLtg19Dp
	 4z5ZxcI+aazVKOygvZASXVoKUCqdo2SSMgvmjDRWS0PZfoBmWqYO8v0xaZcR/kcpoGRqH
	 6EWTuxFXK2oYPxZINslZox2dh1r3goKIBV56lSmORwnhsICDmNVYwQGz8FWIevS1WrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965198;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=63RMAzDrWp7YKBpZjuiFusdsHXPzKP98rgnJpwkoEio=;
	b=LqLmoRVcqaLI9IVbRvKgxgyAHfpdxiC//5bj5EruUUQbcNQqbcM4L0LY0qAXKfogrX5k
	 /RXhRA4ipMZ4PDQXwVhJxZmUmZ+DBbi7HXOdPRdxSInbaaMbjcvZSaSEI7S9MRsZkfPGo
	 RFE1RZ27b2ri9KG06Jb1LmtZt6Z/SS2MvannMxDAeG6H+ggaU4Fexyf1Xm7MZaI03GpS4
	 sN03QL+u7Tw3+Q4T0FMX45OnUfE3xpzkdcFqP74UkIeB2nGlhJgUCZIkZTHibhErlQh/F
	 oDl2m5e4ULY1fKHPfATyDodQThUmrbdC/hoUA2KhhVhSg4xLIvoTyvdGZCS6iLJQnGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=gvbGhNg4;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E4C5606A31D;
	Fri, 11 Dec 2026 04:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=gvbGhNg4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=gvbGhNg4yhEUB1p6fIuJZZgTC8aM51FUdfNJ3FBj1OL7BOkL1Oweg3IW8nehpFixJY+xopnBYFnHs
	 Te3YfdeB+eCiQ8/tI5A/9HEeAAtWt3SiTSnhia5MnB8TAcOIsPG43TuG6glTYT/V8amVZ/fjQf316Y
	 Yc69C2g5Epr8Ct8Y=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b1b8347269-82711;
	Fri, 11 Dec 2026 12:59:53 +0800 (CST)
X-RM-TRANSID:2ee86b1b8347269-82711
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b1b8337814-a4151;
	Fri, 11 Dec 2026 12:59:53 +0800 (CST)
X-RM-TRANSID:2ee76b1b8337814-a4151
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/2] virtio_net: restore the receive filters on resume
Date: Thu, 10 Dec 2026 20:59:30 -0800
Message-ID: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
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

A virtio_net interface can lose traffic after suspend/resume: the reset
puts the MAC address back to the default and empties the VLAN filter
table, and the driver doesn't set them again. Patch 1 restores the MAC
address, patch 2 the VLAN table.

Tested with s2idle on arm64 (TCG) and with S3 and hibernation on x86
(KVM), KASAN and lockdep on. Unicast ARP replies after resume, the same
in all three:

                            before   after
  new MAC, untagged          0/5      5/5
  default MAC, VLAN 100      0/5      5/5
  new MAC, VLAN 100          0/5      5/5

With vhost-net the device state is lost too, but packets bypass QEMU's
filter, so none are dropped. The virtio_net selftest passes.

The issues were found with the help of an AI coding assistant.

Haishuang Yan (2):
  virtio_net: restore the MAC address on resume
  virtio_net: restore the VLAN filter table on resume

 drivers/net/virtio_net.c | 76 ++++++++++++++++++++++++++--------------
 1 file changed, 50 insertions(+), 26 deletions(-)


base-commit: acd9eeed81f734009a5ef96724962f300a8ec525
-- 
2.43.0



