Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234559;
	b=zWNTk/JxneCwUR+wEC8KoeryCRUzap/3Bdes2P2Ii/AC8nRGuXc8+Dts/7N2Dh92yP7i
	 RohRXCFt2PIgqIpBr/mxTO3MiqYSOMozVIFdC9Fj0S1Tq1+LV9rcukhUY07M0LdP05jdv
	 t6OoOa0pEjguI7jKMSuHfw6hjaioI6KK6qbpn/hiS1XaNjJgmx0mvUwaPNEEcYeQyqbjK
	 Mpi9brG5sTgP9xY7pvFHHxecXF21mOSGs3486b/Xzwo2CkH1b6qDGPtkT36H/+RSPtF2x
	 Y7nEw62wPSrm4XAvVZWzsmFSjaJtiN4WzsoY8h9Yn819a2u8VaxJXR6ErUuYlZX5MIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234559;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TswxJzizWxPBXAqVWseQSH92eXTIjtsCheZDijmReFA=;
	b=sj2XKJsXtPzUacFmyNPKll14dBkvDXWvkViO1BBmvXxwZSbcaH6s782ctntj0YhsMuSc
	 JLQb9BYr6cNLG8QuI1+D0zvZw8iOGZGdUlIzWHSDc4lD6x8p4waOH1uWzWYDHKGI4ajwk
	 qADEnHz78XFnrHXYaKEXWpb3IRMZ0ExOEMwJ145uSMQtNXwkDIjsgtY/R7VAkLErtqXfs
	 a8rwuS37uLUjE0ipNKNBxTNvMv2/P2G5PLnuNawUxbiHqZNkJzBuxHIqFTMWkEPaMx03B
	 cLwppOeTv2WHhUs0TqGYA4ZDATDTvsmZw0AG+ZzShXm3wCo4ILTuAo0x2kpY4PQoEcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=U48conWN;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A90C606A31D;
	Mon, 14 Dec 2026 07:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A90C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=U48conWN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=U48conWNIQrUmp9nEV22gh73ew4M+dZZ07u6J6Mds/FvoQZbebrm1eNRifAiHqXhVqRVuY8zONZD0
	 Rc/m0fETbrLZQCuaHvxSuFHLrIKHh/07863q2eUZ0h8MWNc82lye045ZmYRpCb3pKklapifFlCkXI9
	 LCozsNnc3dyLTQtY=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b1f9f7bde0-362f8;
	Mon, 14 Dec 2026 15:49:15 +0800 (CST)
X-RM-TRANSID:2ee26b1f9f7bde0-362f8
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b1f9f70114-2434b;
	Mon, 14 Dec 2026 15:49:15 +0800 (CST)
X-RM-TRANSID:2ee86b1f9f70114-2434b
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
Subject: Re: [PATCH net 0/2] virtio_net: restore the receive filters on resume
Date: Sun, 13 Dec 2026 23:49:04 -0800
Message-ID: <20261214074905.4539-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was replaced by v2, and v3 follows:
https://lore.kernel.org/netdev/20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com/

pw-bot: changes-requested


