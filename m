Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330195;
	b=xZYRk2vFZYOzEsmFGXMO4pUCqAAoTa5S6li8BBiN5uSXxXpoS+VlD5aHfkBeu/Q0efGw
	 iEq/M2ktfCDezoaE/wTVsoSYB74ogk7VWujNsG93btK7t67V06VzaAeugStt/IBwjpK8R
	 ackrbJ24lFZRIpfbQh4cfCYJbvaYdaZtcqoq15SS/13J9F6YnyWGuH2eUBVMHyUfoe82M
	 L48fAzxi7xSPSOG7be4woht6XosoCa3LHlv33uZpKNbxpZ0Dl98IesTyACWyweOGb3Q7S
	 Cye+qg+a7hYUzosWdnSFPJG35IDEGj0ts2o+9CXhdL9cx9FpSXldCL2DU1kOm+QuWjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330195;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tf5qARzbYESUlrEgTDFfIZmWTiiBmDXBBqPmmM/+77s=;
	b=A5Ttil6PHk8IEc3EOZUSjA+0H8eBVhItiyUrELLYvstlQwf7UKazF9IDzrGcngtUepaQ
	 sCQRUWhvK4Pazt8NPwn1NrikVn6ByFSC3JHh61thld4L4JswTa1YWIyxYjIFKtYCcplxU
	 6/FZgQyM8HVPYG/YNQkYvCOqqm3gzdK8NxGuWYZu9IDO7RGjCiHU2mpeo2CzsLqSVR6vH
	 50z4RAXeUWaFX4Vv7xhnLV6NnBuaG2yHUfd7HNrfgzdzZOFbyWVcrUkDenLR2VDpRqUdb
	 C7B4Umm+G5xbrE4D4mwNvkiWZ0YeA9AVGzgbe4QTOWqGYsyrAARRunThO9O8YnUstrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=pyMZNuxS;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4948B606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4948B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=pyMZNuxS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=pyMZNuxSSQ2doYNNwWC+CHlBnaNbXR0EsgES0fO9WyYGKN3EMDxMFHaF0TCvfCrjCQ1JQMruYw/8e
	 Tcw0j9e+p5VsdG+v9bHl0dJOcm8Krqu+jdX1wvfjVz3u3p2pcH2ubztZHyPuG56Ly27vCSrKZz5/k/
	 T7gr4esoRtLYIezw=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b21150f43d-d3790;
	Tue, 15 Dec 2026 18:23:11 +0800 (CST)
X-RM-TRANSID:2ee66b21150f43d-d3790
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from desktop-c950f82eaac8410e-20260515094303939 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b21150b7ec-57de5;
	Tue, 15 Dec 2026 18:23:11 +0800 (CST)
X-RM-TRANSID:2ee56b21150b7ec-57de5
From: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>,
	Amit Shah <amit@kernel.org>,
	Jia Jia <physicalmtea@gmail.com>,
	Stjepan Poljak <stjepan.poljak@gmail.com>,
	"Jiaming Fan" <fan.jiaming@hotmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Rusty Russell <rusty@rustcorp.com.au>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] virtio_console: treat the ports as unplugged after a failed restore
Date: Tue, 15 Dec 2026 18:23:08 +0800
Message-ID: <20261215102308.1054-1-zhaimingbing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20261215022235-mutt-send-email-mst@kernel.org>
References: <20261215022235-mutt-send-email-mst@kernel.org>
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

Same bug as Jia Jia's April report and the variants in that thread:
freeze frees the virtqueues, and a failed restore or an unbind with a
port fd open leaves the ports with dangling pointers while the driver
stays bound.  v1 was an independent find -- Jiaming Fan's pointer
later in this thread was the first we saw of the April series.  I
won't post a v4.


